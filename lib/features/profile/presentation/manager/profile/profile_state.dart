part of 'profile_bloc.dart';

@immutable
sealed class ProfileState {
  const ProfileState();
}

final class ProfileInitialState extends ProfileState {
  const ProfileInitialState();
}

final class ProfileLoadingState extends ProfileState {
  const ProfileLoadingState();
}

final class ProfileSuccessState extends ProfileState {
  final ProfileEntity profile;
  const ProfileSuccessState({required this.profile});
}

final class ProfileFailureState extends ProfileState {
  final String errorMessage;
  const ProfileFailureState({required this.errorMessage});
}
