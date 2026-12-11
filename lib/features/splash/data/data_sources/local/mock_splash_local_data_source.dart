import '../../models/splash_session_model.dart';

/// Local data source contract for reading startup session state.
abstract interface class SplashLocalDataSource {
  Future<SplashSessionModel> getSplashSession();
}

/// Mock local data source simulating startup session resolution over a 2s delay.
class MockSplashLocalDataSource implements SplashLocalDataSource {
  const MockSplashLocalDataSource({
    this.delay = const Duration(seconds: 5),
    this.hasCompletedOnboard = false,
    this.isSignedIn = false,
  });

  final Duration delay;
  final bool hasCompletedOnboard;
  final bool isSignedIn;

  @override
  Future<SplashSessionModel> getSplashSession() async {
    if (delay > Duration.zero) {
      await Future<void>.delayed(delay);
    }
    return SplashSessionModel(
      hasCompletedOnboard: hasCompletedOnboard,
      isSignedIn: isSignedIn,
    );
  }
}
