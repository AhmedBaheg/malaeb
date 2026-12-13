import 'package:injectable/injectable.dart';
import 'package:malaeb/core/result/result.dart';
import 'package:malaeb/features/onboard/domain/repositories/onboard_repository.dart';

/// Marks onboarding as completed when the user chooses an action.
@lazySingleton
class CompleteOnboardUseCase {
  final OnboardRepository _onboardRepository;

  const CompleteOnboardUseCase({required this._onboardRepository});

  Future<Result<void>> call() async {
    return await _onboardRepository.markOnboardCompleted();
  }
}
