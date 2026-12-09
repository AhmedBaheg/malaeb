/// Base event class for [ProfileBloc].
sealed class ProfileEvent {
  const ProfileEvent();
}

/// Triggers initial loading of the player's profile and upcoming booking.
final class ProfileStarted extends ProfileEvent {
  const ProfileStarted();
}
