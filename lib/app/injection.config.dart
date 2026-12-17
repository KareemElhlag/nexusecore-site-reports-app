// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:connectivity_plus/connectivity_plus.dart' as _i895;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:nexusecore_site_reports_app/app/injection.dart' as _i799;
import 'package:nexusecore_site_reports_app/core/shared/locale_cubit.dart'
    as _i203;
import 'package:nexusecore_site_reports_app/core/storage/database.dart' as _i61;
import 'package:nexusecore_site_reports_app/features/auth/auth_cubit.dart'
    as _i256;
import 'package:nexusecore_site_reports_app/features/auth/session_store.dart'
    as _i95;
import 'package:nexusecore_site_reports_app/features/push/push_service.dart'
    as _i526;
import 'package:nexusecore_site_reports_app/features/reports/draft_store.dart'
    as _i431;
import 'package:nexusecore_site_reports_app/features/reports/reports_repository.dart'
    as _i513;
import 'package:nexusecore_site_reports_app/features/reports/sync_queue.dart'
    as _i300;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final platformModule = _$PlatformModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => platformModule.preferences,
      preResolve: true,
    );
    gh.lazySingleton<_i558.FlutterSecureStorage>(
      () => platformModule.secureStorage,
    );
    gh.lazySingleton<_i895.Connectivity>(() => platformModule.connectivity);
    gh.lazySingleton<_i61.ReportsDatabase>(() => _i61.ReportsDatabase());
    gh.lazySingleton<_i431.DraftStore>(
      () => _i431.DraftStore(gh<_i61.ReportsDatabase>()),
    );
    gh.lazySingleton<_i95.SessionStore>(
      () => _i95.SessionStore(gh<_i558.FlutterSecureStorage>()),
    );
    gh.lazySingleton<_i513.ReportsRepository>(
      () => _i513.ReportsRepository(gh<_i95.SessionStore>()),
    );
    gh.lazySingleton<_i203.LocaleCubit>(
      () => _i203.LocaleCubit(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i256.AuthCubit>(
      () => _i256.AuthCubit(gh<_i95.SessionStore>()),
    );
    gh.lazySingleton<_i526.PushService>(
      () => _i526.PushService(
        gh<_i95.SessionStore>(),
        gh<_i460.SharedPreferences>(),
        gh<_i513.ReportsRepository>(),
      ),
    );
    gh.lazySingleton<_i300.SyncQueue>(
      () => _i300.SyncQueue(
        gh<_i431.DraftStore>(),
        gh<_i513.ReportsRepository>(),
        gh<_i95.SessionStore>(),
        gh<_i895.Connectivity>(),
      ),
    );
    return this;
  }
}

class _$PlatformModule extends _i799.PlatformModule {}
