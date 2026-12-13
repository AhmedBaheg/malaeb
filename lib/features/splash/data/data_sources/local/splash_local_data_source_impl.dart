import 'package:injectable/injectable.dart';
import 'package:malaeb/features/auth/data/data_sources/local/auth_local_data_source.dart';
import 'package:malaeb/features/onboard/data/data_sources/local/onboard_local_data_source.dart';
import 'package:malaeb/features/splash/data/data_sources/local/splash_local_data_source.dart';
import 'package:malaeb/features/splash/data/models/splash_session_model.dart';

/// Persistent local data source checking onboarding completion and saved auth token.
@LazySingleton(as: SplashLocalDataSource)
class SplashLocalDataSourceImpl implements SplashLocalDataSource {
  final OnboardLocalDataSource _onboardLocalDataSource;
  final AuthLocalDataSource _authLocalDataSource;
  final Duration _delay;

  const SplashLocalDataSourceImpl({
    required this._onboardLocalDataSource,
    required this._authLocalDataSource,
    @Named('splashDelay') this._delay = const Duration(seconds: 5),
  });

  @override
  Future<SplashSessionModel> getSplashSession() async {
    final onboardFuture = _readOnboardCompleted();
    final signedInFuture = _hasSavedToken();
    if (_delay > Duration.zero) {
      await Future<void>.delayed(_delay);
    }
    return SplashSessionModel(
      hasCompletedOnboard: await onboardFuture,
      isSignedIn: await signedInFuture,
    );
  }

  Future<bool> _readOnboardCompleted() async {
    try {
      return await _onboardLocalDataSource.isOnboardCompleted();
    } catch (_) {
      return false;
    }
  }

  Future<bool> _hasSavedToken() async {
    try {
      final token = await _authLocalDataSource.getToken();
      return token != null && token.trim().isNotEmpty;
    } catch (_) {
      return false;
    }
  }
}
