import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/use_cases/get_player_profile_use_case.dart';
import 'profile_event.dart';
import 'profile_state.dart';

/// Manages loading and presenting the player's profile state.
class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  ProfileBloc({required GetPlayerProfileUseCase getPlayerProfile})
    : this._internal(getPlayerProfile);

  ProfileBloc._internal(this._getPlayerProfile)
    : super(const ProfileInitial()) {
    on<ProfileStarted>(_onStarted);
  }

  final GetPlayerProfileUseCase _getPlayerProfile;

  Future<void> _onStarted(
    ProfileStarted event,
    Emitter<ProfileState> emit,
  ) async {
    emit(const ProfileLoading());
    try {
      final profile = await _getPlayerProfile();
      emit(ProfileLoaded(profile));
    } catch (error) {
      emit(ProfileError(error.toString()));
    }
  }
}
