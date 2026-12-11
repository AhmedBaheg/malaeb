import '../../domain/entities/splash_destination.dart';
import '../../domain/repositories/splash_repository.dart';
import '../data_sources/local/mock_splash_local_data_source.dart';

/// Repository resolving the startup route from [SplashLocalDataSource] flags.
class SplashRepositoryImpl implements SplashRepository {
  const SplashRepositoryImpl(this._localDataSource);

  final SplashLocalDataSource _localDataSource;

  @override
  Future<SplashDestination> resolveDestination() async {
    final session = (await _localDataSource.getSplashSession()).toEntity();
    if (!session.hasCompletedOnboard) {
      return SplashDestination.onboard;
    }
    if (!session.isSignedIn) {
      return SplashDestination.login;
    }
    return SplashDestination.home;
  }
}
