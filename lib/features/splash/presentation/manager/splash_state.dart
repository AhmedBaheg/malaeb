import 'package:malaeb/features/splash/domain/entities/splash_destination.dart';

/// Base state class for [SplashBloc].
sealed class SplashState {
  const SplashState();
}

/// Initial state before the splash check runs.
final class SplashInitial extends SplashState {
  const SplashInitial();
}

/// Loading state while startup checks and splash animation run.
final class SplashLoading extends SplashState {
  const SplashLoading();
}

/// Navigation trigger once the splash sequence resolves [destination].
final class SplashNavigate extends SplashState {
  const SplashNavigate(this.destination);

  final SplashDestination destination;
}

/// Error state when resolving startup configuration fails.
final class SplashError extends SplashState {
  const SplashError(this.message);

  final String message;
}
