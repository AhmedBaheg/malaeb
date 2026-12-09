import '../repositories/onboard_repository.dart';

/// Marks onboarding as completed when the user chooses an action.
class CompleteOnboardUseCase {
  const CompleteOnboardUseCase(this._repository);

  final OnboardRepository _repository;

  Future<void> call() => _repository.markOnboardCompleted();
}
