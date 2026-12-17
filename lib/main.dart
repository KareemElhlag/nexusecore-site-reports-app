import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'app/app.dart';
import 'app/injection.dart';
import 'core/network/config.dart';
import 'features/auth/session_store.dart';
import 'features/push/local_report_alerts.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (mobilePushAvailable) {
    FirebaseMessaging.onBackgroundMessage(showBackgroundReportAlert);
  }
  await configureDependencies();
  await services<SessionStore>().restore();
  runApp(const SiteReportsApp());
}
