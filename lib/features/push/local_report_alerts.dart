import 'dart:math';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import '../../core/network/config.dart';
import 'push_audience.dart';

const _settings = InitializationSettings(
  android: AndroidInitializationSettings('ic_report_notification'),
  iOS: DarwinInitializationSettings(
    requestAlertPermission: false,
    requestBadgePermission: false,
    requestSoundPermission: false,
  ),
);

Future<void> initializeReportAlerts(
  FlutterLocalNotificationsPlugin alerts, {
  DidReceiveNotificationResponseCallback? onTap,
}) async {
  await alerts.initialize(
    settings: _settings,
    onDidReceiveNotificationResponse: onTap,
  );
}

@pragma('vm:entry-point')
Future<void> showBackgroundReportAlert(RemoteMessage message) async {
  if (!mobilePushAvailable) return;
  try {
    final grant = await readPushGrant();
    final report = reportForPush(
      message.data,
      grant,
      dataOnly: message.notification == null,
      origin: gateway,
    );
    if (report == null || grant == null) return;
    final alerts = FlutterLocalNotificationsPlugin();
    // Android uses a separate engine. Do not replace the tap handler in the
    // app's existing iOS engine by initializing the plugin there again.
    if (defaultTargetPlatform == TargetPlatform.android) {
      await initializeReportAlerts(alerts);
    }
    if (await readPushGrant() != grant) return;
    final copy = pushAlertCopy(PlatformDispatcher.instance.locale.languageCode);
    final notificationId = Random.secure().nextInt(1 << 31);
    await alerts.show(
      id: notificationId,
      title: copy.title,
      body: copy.body,
      notificationDetails: NotificationDetails(
        android: AndroidNotificationDetails(
          'site_report_status',
          copy.title,
          icon: 'ic_report_notification',
          importance: Importance.high,
          priority: Priority.high,
          visibility: NotificationVisibility.public,
        ),
        iOS: const DarwinNotificationDetails(),
      ),
      payload: pushTapPayload(report, grant),
    );
    // Account changed during the platform call. Remove this generic alert.
    if (await readPushGrant() != grant) await alerts.cancel(id: notificationId);
  } catch (_) {
    // Do not display an unscoped notification if storage/plugin is unavailable.
  }
}
