/// Local data source contract for onboarding completion state.
abstract interface class OnboardLocalDataSource {
  Future<void> saveOnboardCompleted();

  Future<bool> isOnboardCompleted();
}

/// In-memory local data source tracking whether onboarding was completed.
class OnboardLocalDataSourceImpl implements OnboardLocalDataSource {
  bool _isCompleted = false;

  @override
  Future<void> saveOnboardCompleted() async {
    _isCompleted = true;
  }

  @override
  Future<bool> isOnboardCompleted() async {
    return _isCompleted;
  }
}
