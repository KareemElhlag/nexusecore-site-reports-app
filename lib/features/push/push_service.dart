import 'dart:async';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import '../../core/network/config.dart';
import '../../core/network/result.dart';
import '../auth/session_store.dart';
import '../reports/reports_repository.dart';
import 'push_api.dart';

class ReportPush {
  const ReportPush(this.reportId, {required this.open});
  final String reportId;
  final bool open;
}

@lazySingleton
class PushService {
  PushService(this._store, this._prefs)
    : _api = PushApi(authenticatedDio(_store));
  final SessionStore _store;
  final SharedPreferences _prefs;
  final PushApi _api;
  final events = StreamController<ReportPush>.broadcast();
  FirebaseMessaging? _messaging;
  bool _asked = false;
  bool _busy = false;
  bool get available =>
      fcmEnabled &&
      !kIsWeb &&
      [
        TargetPlatform.android,
        TargetPlatform.iOS,
      ].contains(defaultTargetPlatform);
  String get _os =>
      defaultTargetPlatform == TargetPlatform.android ? 'android' : 'ios';
  static const _enabled = 'fcm.enabled';
  static const _token = 'fcm.token';
  static const _id = 'fcm.installation';

  Future<void> start() async {
    if (!available) return;
    try {
      await Firebase.initializeApp();
      _messaging = FirebaseMessaging.instance;
      // Disable SDK auto token generation until the engineer enables notifications.
      _asked = _prefs.getBool(_enabled) == true;
      await _messaging!.setAutoInitEnabled(_asked);
      FirebaseMessaging.onMessage.listen((m) => _handle(m, open: false));
      FirebaseMessaging.onMessageOpenedApp.listen(
        (m) => _handle(m, open: true),
      );
      _messaging!.onTokenRefresh.listen((token) {
        if (_asked) unawaited(_register(token));
      });
      _store.changes.stream.listen((s) {
        if (s != null && _asked) unawaited(_update());
      });
      final initial = await _messaging!.getInitialMessage();
      if (initial != null) _handle(initial, open: true);
      if (_asked) await _update();
    } catch (_) {
      // Firebase config is optional for testing the rest of M5.
      _messaging = null;
    }
  }

  Future<bool> enable() async {
    final messaging = _messaging;
    if (messaging == null || _store.current == null) return false;
    try {
      final settings = await messaging.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );
      if (![
        AuthorizationStatus.authorized,
        AuthorizationStatus.provisional,
      ].contains(settings.authorizationStatus)) {
        return false;
      }
      await _prefs.setBool(_enabled, true);
      _asked = true;
      await messaging.setAutoInitEnabled(true);
      return _update();
    } catch (_) {
      return false;
    }
  }

  Future<bool> _update() async {
    if (_busy || !_asked || _store.current == null) return false;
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
    if (session == null || !_asked) return false;
    try {
      final id = _prefs.getString(_id) ?? const Uuid().v4();
      await _prefs.setString(_id, id);
      await _prefs.setString(_token, token);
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

  Future<void> deregisterBeforeLogout() async {
    if (!available) return;
    _asked = false;
    final scope = _store.current?.scope;
    final id = _prefs.getString(_id);
    await _prefs.remove(_enabled);
    await _prefs.remove(_token);
    await _prefs.remove(_id);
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

  void _handle(RemoteMessage message, {required bool open}) {
    final s = _store.current;
    final data = message.data;
    final id = data['reportId'];
    if (!_asked ||
        s == null ||
        (data['type'] != 'report.approved' &&
            data['type'] != 'report.rejected') ||
        data['tenantId'] != s.tenantId ||
        data['userId'] != s.userId ||
        id is! String ||
        !RegExp(
          r'^[0-9a-fA-F]{8}(?:-[0-9a-fA-F]{4}){3}-[0-9a-fA-F]{12}$',
        ).hasMatch(id)) {
      return;
    }
    events.add(ReportPush(id, open: open));
  }
}
