import 'package:malaeb/features/onboard/domain/entities/onboard_destination.dart';

/// Base state for [OnboardBloc].
sealed class OnboardState {
  const OnboardState();
}

/// Initial idle state for the onboarding screen.
final class OnboardInitial extends OnboardState {
  const OnboardInitial();
}

/// State emitted when an onboarding action requests navigation.
final class OnboardNavigate extends OnboardState {
  const OnboardNavigate(this.destination);

  final OnboardDestination destination;
}
