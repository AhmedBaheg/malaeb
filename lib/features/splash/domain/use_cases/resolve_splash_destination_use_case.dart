import '../entities/splash_destination.dart';
import '../repositories/splash_repository.dart';

/// Resolves which initial flow the app should open after the splash screen.
class ResolveSplashDestinationUseCase {
  const ResolveSplashDestinationUseCase(this._repository);

  final SplashRepository _repository;

  Future<SplashDestination> call() => _repository.resolveDestination();
}
