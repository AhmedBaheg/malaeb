import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';
import 'package:malaeb/core/result/result.dart';
import 'package:malaeb/features/profile/domain/entities/profile_entity.dart';
import 'package:malaeb/features/profile/domain/use_cases/get_profile_use_case.dart';

part 'profile_event.dart';
part 'profile_state.dart';

@injectable
class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final GetProfileUseCase _getProfileUseCase;

  ProfileBloc({required this._getProfileUseCase})
    : super(ProfileInitialState()) {
    on<ProfileEvent>(getProfile);
  }

  Future<void> getProfile(
    ProfileEvent event,
    Emitter<ProfileState> emit,
  ) async {
    emit(ProfileLoadingState());

    final result = await _getProfileUseCase.getProfile();

    if (result is Success<ProfileEntity>) {
      emit(ProfileSuccessState(profile: result.data));
    } else if (result is Failure<ProfileEntity>) {
      emit(ProfileFailureState(errorMessage: result.errorMessage));
    }
  }
}
