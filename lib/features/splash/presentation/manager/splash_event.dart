/// Base event class for [SplashBloc].
sealed class SplashEvent {
  const SplashEvent();
}

/// Triggers the splash sequence and resolves the initial destination.
final class SplashStarted extends SplashEvent {
  const SplashStarted();
}
