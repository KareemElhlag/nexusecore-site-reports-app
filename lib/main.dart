import 'package:flutter/material.dart';
import 'app/app.dart';
import 'app/injection.dart';
import 'features/auth/session_store.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  await services<SessionStore>().restore();
  runApp(const SiteReportsApp());
}
