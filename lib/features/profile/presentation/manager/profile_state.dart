import '../../domain/entities/player_profile.dart';

/// Base state class for [ProfileBloc].
sealed class ProfileState {
  const ProfileState();
}

/// Initial state before profile loading starts.
final class ProfileInitial extends ProfileState {
  const ProfileInitial();
}

/// Loading state while fetching profile data.
final class ProfileLoading extends ProfileState {
  const ProfileLoading();
}

/// Loaded state containing [profile] details, stats, and upcoming booking.
final class ProfileLoaded extends ProfileState {
  const ProfileLoaded(this.profile);

  final PlayerProfile profile;
}

/// Error state when profile loading fails.
final class ProfileError extends ProfileState {
  const ProfileError(this.message);

  final String message;
}
