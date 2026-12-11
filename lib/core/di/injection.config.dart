// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:malaeb/core/di/register_module.dart' as _i213;
import 'package:malaeb/core/services/api_service.dart' as _i361;
import 'package:malaeb/features/auth/data/data_sources/local/auth_local_data_source.dart'
    as _i252;
import 'package:malaeb/features/auth/data/data_sources/local/auth_local_data_source_impl.dart'
    as _i1033;
import 'package:malaeb/features/auth/data/data_sources/remote/auth_remote_data_source.dart'
    as _i882;
import 'package:malaeb/features/auth/data/data_sources/remote/auth_remote_data_source_impl.dart'
    as _i787;
import 'package:malaeb/features/auth/data/repo/auth_repo_impl.dart' as _i41;
import 'package:malaeb/features/auth/domain/repo/auth_repo.dart' as _i635;
import 'package:malaeb/features/auth/domain/use_cases/create_account_use_case.dart'
    as _i209;
import 'package:malaeb/features/auth/domain/use_cases/sign_in_use_case.dart'
    as _i233;
import 'package:malaeb/features/auth/domain/use_cases/sign_out_use_case.dart'
    as _i337;
import 'package:malaeb/features/auth/presentation/manager/auth_bloc.dart'
    as _i396;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    gh.lazySingleton<_i558.FlutterSecureStorage>(
      () => registerModule.secureStorage,
    );
    gh.lazySingleton<_i361.ApiService>(() => registerModule.apiService);
    gh.lazySingleton<_i252.AuthLocalDataSource>(
      () => _i1033.AuthLocalDataSourceImpl(
        storage: gh<_i558.FlutterSecureStorage>(),
      ),
    );
    gh.lazySingleton<_i882.AuthRemoteDataSource>(
      () => _i787.AuthRemoteDataSourceImpl(apiService: gh<_i361.ApiService>()),
    );
    gh.lazySingleton<_i635.AuthRepo>(
      () => _i41.AuthRepoImpl(
        authRemoteDataSource: gh<_i882.AuthRemoteDataSource>(),
        authLocalDataSource: gh<_i252.AuthLocalDataSource>(),
        apiService: gh<_i361.ApiService>(),
      ),
    );
    gh.lazySingleton<_i209.CreateAccountUseCase>(
      () => _i209.CreateAccountUseCase(authRepo: gh<_i635.AuthRepo>()),
    );
    gh.lazySingleton<_i233.SignInUseCase>(
      () => _i233.SignInUseCase(authRepo: gh<_i635.AuthRepo>()),
    );
    gh.lazySingleton<_i337.SignOutUseCase>(
      () => _i337.SignOutUseCase(authRepo: gh<_i635.AuthRepo>()),
    );
    gh.factory<_i396.AuthBloc>(
      () => _i396.AuthBloc(
        signInUseCase: gh<_i233.SignInUseCase>(),
        createAccountUseCase: gh<_i209.CreateAccountUseCase>(),
        signOutUseCase: gh<_i337.SignOutUseCase>(),
      ),
    );
    return this;
  }
}

class _$RegisterModule extends _i213.RegisterModule {}
