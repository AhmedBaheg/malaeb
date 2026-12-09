/// Base event for [OnboardBloc].
sealed class OnboardEvent {
  const OnboardEvent();
}

/// Dispatched when the user taps the primary "Get Started" action.
final class OnboardGetStartedPressed extends OnboardEvent {
  const OnboardGetStartedPressed();
}

/// Dispatched when the user taps "I Already Have an Account".
final class OnboardExistingAccountPressed extends OnboardEvent {
  const OnboardExistingAccountPressed();
}

