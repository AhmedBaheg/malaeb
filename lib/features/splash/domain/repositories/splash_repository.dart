import '../entities/splash_destination.dart';

/// Repository contract for resolving the initial destination at app startup.
abstract interface class SplashRepository {
  Future<SplashDestination> resolveDestination();
}
