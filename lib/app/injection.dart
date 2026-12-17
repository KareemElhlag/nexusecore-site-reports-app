import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'injection.config.dart';

final services = GetIt.instance;
@InjectableInit()
Future<void> configureDependencies() async {
  await services.init();
}

@module
abstract class PlatformModule {
  @preResolve
  Future<SharedPreferences> get preferences => SharedPreferences.getInstance();
  @lazySingleton
  FlutterSecureStorage get secureStorage => const FlutterSecureStorage();
  @lazySingleton
  Connectivity get connectivity => Connectivity();
}
