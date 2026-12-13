part of 'pitch_bloc.dart';

@immutable
sealed class PitchState {
  const PitchState();
}

final class PitchInitialState extends PitchState {
  const PitchInitialState();
}

final class PitchLoadingState extends PitchState {
  const PitchLoadingState();
}

final class PitchSuccessState extends PitchState {
  const PitchSuccessState({required this.pitch});

  final PitchEntity pitch;
}

final class PitchFailureState extends PitchState {
  const PitchFailureState({required this.errorMessage});

  final String errorMessage;
}
