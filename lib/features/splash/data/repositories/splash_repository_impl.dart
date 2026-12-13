import 'package:injectable/injectable.dart';
import 'package:malaeb/core/error/api_exception.dart';
import 'package:malaeb/core/result/result.dart';
import 'package:malaeb/features/splash/data/data_sources/local/splash_local_data_source.dart';
import 'package:malaeb/features/splash/domain/entities/splash_destination.dart';
import 'package:malaeb/features/splash/domain/repositories/splash_repository.dart';

/// Repository resolving the startup route from [SplashLocalDataSource] flags.
@LazySingleton(as: SplashRepository)
class SplashRepositoryImpl implements SplashRepository {
  final SplashLocalDataSource _localDataSource;

  const SplashRepositoryImpl({required this._localDataSource});

  @override
  Future<Result<SplashDestination>> resolveDestination() async {
    try {
      final session = (await _localDataSource.getSplashSession()).toEntity();
      if (!session.hasCompletedOnboard) {
        return const Success(data: SplashDestination.onboard);
      }
      if (!session.isSignedIn) {
        return const Success(data: SplashDestination.login);
      }
      return const Success(data: SplashDestination.home);
    } on ApiException catch (e) {
      return Failure(errorMessage: e.message, statusCode: e.statusCode);
    } catch (e) {
      return Failure(errorMessage: e.toString());
    }
  }
}
