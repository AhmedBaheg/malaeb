part of 'profile_bloc.dart';

@immutable
sealed class ProfileEvent {
  const ProfileEvent();
}

final class GetProfileEvent extends ProfileEvent {
  const GetProfileEvent();
}
