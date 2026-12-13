import 'package:malaeb/core/result/result.dart';

/// Repository contract for persisting onboarding completion state.
abstract class OnboardRepository {
  Future<Result<void>> markOnboardCompleted();

  Future<Result<bool>> isOnboardCompleted();
}
