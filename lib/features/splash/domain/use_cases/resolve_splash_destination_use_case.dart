import 'package:injectable/injectable.dart';
import 'package:malaeb/core/result/result.dart';
import 'package:malaeb/features/splash/domain/entities/splash_destination.dart';
import 'package:malaeb/features/splash/domain/repositories/splash_repository.dart';

/// Resolves which initial flow the app should open after the splash screen.
@lazySingleton
class ResolveSplashDestinationUseCase {
  final SplashRepository _splashRepository;

  const ResolveSplashDestinationUseCase({required this._splashRepository});

  Future<Result<SplashDestination>> call() async {
    return await _splashRepository.resolveDestination();
  }
}
