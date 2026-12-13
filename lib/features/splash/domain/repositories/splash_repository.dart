import 'package:malaeb/core/result/result.dart';
import 'package:malaeb/features/splash/domain/entities/splash_destination.dart';

/// Repository contract resolving the initial route after splash checks.
abstract class SplashRepository {
  Future<Result<SplashDestination>> resolveDestination();
}
