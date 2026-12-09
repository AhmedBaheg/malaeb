/// Repository contract for persisting onboarding completion state.
abstract interface class OnboardRepository {
  Future<void> markOnboardCompleted();

  Future<bool> isOnboardCompleted();
}
