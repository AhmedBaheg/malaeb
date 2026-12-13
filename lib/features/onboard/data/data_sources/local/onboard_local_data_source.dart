/// Local data source contract for onboarding completion state.
abstract class OnboardLocalDataSource {
  Future<void> saveOnboardCompleted();

  Future<bool> isOnboardCompleted();
}
