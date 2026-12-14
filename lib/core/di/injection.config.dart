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
import 'package:malaeb/features/home/data/data_sources/remote/api_home_remote_data_source.dart'
    as _i221;
import 'package:malaeb/features/home/data/data_sources/remote/api_home_remote_data_source_impl.dart'
    as _i1055;
import 'package:malaeb/features/home/data/repo/home_repo_impl.dart' as _i643;
import 'package:malaeb/features/home/domain/repo/home_repo.dart' as _i999;
import 'package:malaeb/features/home/domain/use_cases/get_feature_offer_use_case.dart'
    as _i272;
import 'package:malaeb/features/home/domain/use_cases/get_pitches_use_case.dart'
    as _i1;
import 'package:malaeb/features/home/presentation/manager/home_bloc/home_bloc.dart'
    as _i1010;
import 'package:malaeb/features/home/presentation/manager/hot_offer_bloc/hot_offer_bloc.dart'
    as _i522;
import 'package:malaeb/features/onboard/data/data_sources/local/onboard_local_data_source.dart'
    as _i971;
import 'package:malaeb/features/onboard/data/data_sources/local/onboard_local_data_source_impl.dart'
    as _i793;
import 'package:malaeb/features/onboard/data/repositories/onboard_repository_impl.dart'
    as _i762;
import 'package:malaeb/features/onboard/domain/repositories/onboard_repository.dart'
    as _i647;
import 'package:malaeb/features/onboard/domain/use_cases/complete_onboard_use_case.dart'
    as _i285;
import 'package:malaeb/features/onboard/presentation/manager/onboard_bloc.dart'
    as _i549;
import 'package:malaeb/features/pitch_details/data/data_sources/remote/api_pitch_remote_data_source.dart'
    as _i313;
import 'package:malaeb/features/pitch_details/data/data_sources/remote/api_pitch_remote_data_source_impl.dart'
    as _i678;
import 'package:malaeb/features/pitch_details/data/repo/pitch_repo_impl.dart'
    as _i134;
import 'package:malaeb/features/pitch_details/domain/repo/pitch_repo.dart'
    as _i913;
import 'package:malaeb/features/pitch_details/domain/use_cases/book_pitch_use_case.dart'
    as _i211;
import 'package:malaeb/features/pitch_details/domain/use_cases/get_pitch_details_use_case.dart'
    as _i234;
import 'package:malaeb/features/pitch_details/presentation/manager/booking/book_pitch_bloc.dart'
    as _i819;
import 'package:malaeb/features/pitch_details/presentation/manager/pitch_bloc.dart'
    as _i111;
import 'package:malaeb/features/profile/data/data_source/remote/api_profile_remote_data_source.dart'
    as _i76;
import 'package:malaeb/features/profile/data/data_source/remote/api_profile_remote_data_source_impl.dart'
    as _i667;
import 'package:malaeb/features/profile/data/repo/profile_repo_impl.dart'
    as _i259;
import 'package:malaeb/features/profile/domain/repo/profile_repo.dart'
    as _i1039;
import 'package:malaeb/features/profile/domain/use_cases/get_profile_use_case.dart'
    as _i783;
import 'package:malaeb/features/profile/presentation/manager/profile/profile_bloc.dart'
    as _i504;
import 'package:malaeb/features/splash/data/data_sources/local/splash_local_data_source.dart'
    as _i849;
import 'package:malaeb/features/splash/data/data_sources/local/splash_local_data_source_impl.dart'
    as _i579;
import 'package:malaeb/features/splash/data/repositories/splash_repository_impl.dart'
    as _i248;
import 'package:malaeb/features/splash/domain/repositories/splash_repository.dart'
    as _i513;
import 'package:malaeb/features/splash/domain/use_cases/resolve_splash_destination_use_case.dart'
    as _i508;
import 'package:malaeb/features/splash/presentation/manager/splash_bloc.dart'
    as _i140;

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
    gh.factory<Duration>(
      () => registerModule.homeDelay,
      instanceName: 'homeDelay',
    );
    gh.factory<Duration>(
      () => registerModule.splashDelay,
      instanceName: 'splashDelay',
    );
    gh.lazySingleton<_i971.OnboardLocalDataSource>(
      () => _i793.OnboardLocalDataSourceImpl(
        storage: gh<_i558.FlutterSecureStorage>(),
      ),
    );
    gh.lazySingleton<_i252.AuthLocalDataSource>(
      () => _i1033.AuthLocalDataSourceImpl(
        storage: gh<_i558.FlutterSecureStorage>(),
      ),
    );
    gh.lazySingleton<_i76.ApiProfileRemoteDataSource>(
      () => _i667.ApiProfileRemoteDataSourceImpl(
        apiService: gh<_i361.ApiService>(),
      ),
    );
    gh.lazySingleton<_i313.ApiPitchRemoteDataSource>(
      () => _i678.ApiPitchRemoteDataSourceImpl(
        apiService: gh<_i361.ApiService>(),
      ),
    );
    gh.lazySingleton<_i221.ApiHomeRemoteDataSource>(
      () => _i1055.ApiHomeRemoteDataSourceImpl(
        apiService: gh<_i361.ApiService>(),
      ),
    );
    gh.lazySingleton<_i647.OnboardRepository>(
      () => _i762.OnboardRepositoryImpl(
        localDataSource: gh<_i971.OnboardLocalDataSource>(),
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
    gh.lazySingleton<_i849.SplashLocalDataSource>(
      () => _i579.SplashLocalDataSourceImpl(
        onboardLocalDataSource: gh<_i971.OnboardLocalDataSource>(),
        authLocalDataSource: gh<_i252.AuthLocalDataSource>(),
        delay: gh<Duration>(instanceName: 'splashDelay'),
      ),
    );
    gh.lazySingleton<_i513.SplashRepository>(
      () => _i248.SplashRepositoryImpl(
        localDataSource: gh<_i849.SplashLocalDataSource>(),
      ),
    );
    gh.lazySingleton<_i1039.ProfileRepo>(
      () => _i259.ProfileRepoImpl(
        apiProfileRemoteDataSource: gh<_i76.ApiProfileRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i913.PitchRepo>(
      () => _i134.PitchRepoImpl(
        apiPitchRemoteDataSource: gh<_i313.ApiPitchRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i783.GetProfileUseCase>(
      () => _i783.GetProfileUseCase(profileRepo: gh<_i1039.ProfileRepo>()),
    );
    gh.lazySingleton<_i999.HomeRepo>(
      () => _i643.HomeRepoImpl(
        remoteDataSource: gh<_i221.ApiHomeRemoteDataSource>(),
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
    gh.lazySingleton<_i285.CompleteOnboardUseCase>(
      () => _i285.CompleteOnboardUseCase(
        onboardRepository: gh<_i647.OnboardRepository>(),
      ),
    );
    gh.factory<_i549.OnboardBloc>(
      () => _i549.OnboardBloc(
        completeOnboardUseCase: gh<_i285.CompleteOnboardUseCase>(),
      ),
    );
    gh.lazySingleton<_i272.GetFeatureOfferUseCase>(
      () => _i272.GetFeatureOfferUseCase(homeRepo: gh<_i999.HomeRepo>()),
    );
    gh.lazySingleton<_i1.GetPitchesUseCase>(
      () => _i1.GetPitchesUseCase(homeRepo: gh<_i999.HomeRepo>()),
    );
    gh.lazySingleton<_i211.BookPitchUseCase>(
      () => _i211.BookPitchUseCase(pitchRepo: gh<_i913.PitchRepo>()),
    );
    gh.lazySingleton<_i234.GetPitchDetailsUseCase>(
      () => _i234.GetPitchDetailsUseCase(pitchRepo: gh<_i913.PitchRepo>()),
    );
    gh.lazySingleton<_i508.ResolveSplashDestinationUseCase>(
      () => _i508.ResolveSplashDestinationUseCase(
        splashRepository: gh<_i513.SplashRepository>(),
      ),
    );
    gh.factory<_i396.AuthBloc>(
      () => _i396.AuthBloc(
        signInUseCase: gh<_i233.SignInUseCase>(),
        createAccountUseCase: gh<_i209.CreateAccountUseCase>(),
        signOutUseCase: gh<_i337.SignOutUseCase>(),
      ),
    );
    gh.factory<_i819.BookPitchBloc>(
      () => _i819.BookPitchBloc(bookPitchUseCase: gh<_i211.BookPitchUseCase>()),
    );
    gh.factory<_i111.PitchBloc>(
      () => _i111.PitchBloc(
        getPitchDetailsUseCase: gh<_i234.GetPitchDetailsUseCase>(),
      ),
    );
    gh.factory<_i1010.HomeBloc>(
      () => _i1010.HomeBloc(getPitchesUseCase: gh<_i1.GetPitchesUseCase>()),
    );
    gh.factory<_i522.HotOfferBloc>(
      () => _i522.HotOfferBloc(
        getFeatureOfferUseCase: gh<_i272.GetFeatureOfferUseCase>(),
      ),
    );
    gh.factory<_i504.ProfileBloc>(
      () => _i504.ProfileBloc(getProfileUseCase: gh<_i783.GetProfileUseCase>()),
    );
    gh.factory<_i140.SplashBloc>(
      () => _i140.SplashBloc(
        resolveSplashDestinationUseCase:
            gh<_i508.ResolveSplashDestinationUseCase>(),
      ),
    );
    return this;
  }
}

class _$RegisterModule extends _i213.RegisterModule {}
