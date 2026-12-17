import 'dart:async';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import '../../core/network/config.dart';
import '../../core/network/result.dart';
import '../auth/session_store.dart';
import '../reports/reports_repository.dart';
import 'local_report_alerts.dart';
import 'push_api.dart';
import 'push_audience.dart';

class ReportPush {
  const ReportPush(
    this.reportId,
    this.payload,
    this.scope, {
    required this.open,
  });
  final String reportId;
  final String payload;
  final String scope;
  final bool open;
}

@lazySingleton
class PushService {
  PushService(this._store, this._prefs, this._reports)
    : _api = PushApi(authenticatedDio(_store));
  final SessionStore _store;
  final SharedPreferences _prefs;
  final ReportsRepository _reports;
  final PushApi _api;
  final _alerts = FlutterLocalNotificationsPlugin();
  final events = StreamController<ReportPush>.broadcast();
  FirebaseMessaging? _messaging;
  bool _busy = false;
  bool get available => mobilePushAvailable;
  String get _os =>
      defaultTargetPlatform == TargetPlatform.android ? 'android' : 'ios';
  static const _id = 'fcm.installation';

  Future<void> start() async {
    if (!available) return;
    try {
      await initializeReportAlerts(
        _alerts,
        onTap: (response) {
          unawaited(openTap(response.payload));
        },
      );
      final launch = await _alerts.getNotificationAppLaunchDetails();
      if (launch?.didNotificationLaunchApp == true) {
        unawaited(openTap(launch?.notificationResponse?.payload));
      }
      await Firebase.initializeApp();
      _messaging = FirebaseMessaging.instance;
      final optedIn = pushGrantMatches(await readPushGrant(), _store.current);
      await _messaging!.setAutoInitEnabled(optedIn);
      FirebaseMessaging.onMessage.listen((m) => unawaited(_foreground(m)));
      _messaging!.onTokenRefresh.listen((token) => unawaited(_register(token)));
      _store.changes.stream.listen((s) {
        if (s == null) unawaited(_clearAlerts());
      });
      if (optedIn) await _update();
    } catch (_) {
      // Firebase config is optional for using the rest of the app.
      _messaging = null;
    }
  }

  Future<bool> enable() async {
    final messaging = _messaging;
    final session = _store.current;
    if (messaging == null || session == null) return false;
    try {
      final settings = await messaging.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );
      if (![
            AuthorizationStatus.authorized,
            AuthorizationStatus.provisional,
          ].contains(settings.authorizationStatus) ||
          !samePushAccount(session, _store.current)) {
        return false;
      }
      final existing = await readPushGrant();
      final grant = pushGrantMatches(existing, session)
          ? existing!
          : pushGrantFor(session, const Uuid().v4());
      await writePushGrant(grant);
      if (!samePushAccount(session, _store.current)) {
        if (await readPushGrant() == grant) await clearPushGrant();
        return false;
      }
      await messaging.setAutoInitEnabled(true);
      return _update();
    } catch (_) {
      return false;
    }
  }

  Future<bool> _update() async {
    if (_busy || _store.current == null) return false;
    _busy = true;
    try {
      final token = await _messaging?.getToken();
      return token != null && await _register(token);
    } catch (_) {
      return false;
    } finally {
      _busy = false;
    }
  }

  Future<bool> _register(String token) async {
    final session = _store.current;
    if (session == null) return false;
    try {
      final grant = await readPushGrant();
      if (!pushGrantMatches(grant, session) ||
          !samePushAccount(session, _store.current)) {
        return false;
      }
      final id = _prefs.getString(_id) ?? const Uuid().v4();
      await _prefs.setString(_id, id);
      if (await readPushGrant() != grant ||
          !samePushAccount(session, _store.current)) {
        return false;
      }
      unwrap(
        await _api.register(scopeExtra(session.scope), id, {
          'token': token,
          'platform': _os,
        }),
        (_) {},
      );
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<void> _clearAlerts() async {
    try {
      await _alerts.cancelAll();
    } catch (_) {}
  }

  Future<void> deregisterBeforeLogout() async {
    if (!available) return;
    final scope = _store.current?.scope;
    final id = _prefs.getString(_id);
    try {
      await clearPushGrant();
    } catch (_) {}
    await _clearAlerts();
    try {
      await _prefs.remove(_id);
      await _prefs.remove('fcm.enabled'); // Old, unscoped opt-in is not reused.
      await _prefs.remove('fcm.token');
    } catch (_) {}
    if (scope != null && id != null) {
      try {
        await _api
            .deregister(scopeExtra(scope), id)
            .timeout(const Duration(seconds: 2));
      } catch (_) {}
    }
    try {
      await _messaging?.setAutoInitEnabled(false);
      await _messaging?.deleteToken().timeout(const Duration(seconds: 2));
    } catch (_) {}
  }

  Future<void> _foreground(RemoteMessage message) async {
    try {
      final grant = await readPushGrant();
      final session = _store.current;
      if (session == null ||
          grant == null ||
          !pushGrantMatches(grant, session)) {
        return;
      }
      final report = reportForPush(
        message.data,
        grant,
        dataOnly: message.notification == null,
        origin: session.gatewayOrigin,
      );
      if (report != null) {
        events.add(
          ReportPush(
            report,
            pushTapPayload(report, grant),
            session.scope,
            open: false,
          ),
        );
      }
    } catch (_) {}
  }

  Future<void> openTap(String? payload) async {
    try {
      final grant = await readPushGrant();
      final session = _store.current;
      final id = reportForPushTap(payload, grant, session);
      if (id == null || session == null) return;
      // A previously valid alert is not proof of current report access.
      final detail = await _reports.get(session.scope, id);
      if (detail.report.id.toLowerCase() == id.toLowerCase() &&
          await readPushGrant() == grant &&
          samePushAccount(session, _store.current)) {
        events.add(ReportPush(id, payload!, session.scope, open: true));
      }
    } catch (_) {
      // A stale alert, signed-out session, offline app or access denial stays put.
    }
  }
}
