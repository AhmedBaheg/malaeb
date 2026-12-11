/// Target routes resolved at app startup after the splash sequence finishes.
enum SplashDestination { onboard, login, home }

/// Domain entity capturing startup onboarding and authentication state.
class SplashSession {
  const SplashSession({
    required this.hasCompletedOnboard,
    required this.isSignedIn,
  });

  final bool hasCompletedOnboard;
  final bool isSignedIn;
}
