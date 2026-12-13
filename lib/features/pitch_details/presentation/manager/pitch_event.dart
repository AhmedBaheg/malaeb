part of 'pitch_bloc.dart';

@immutable
sealed class PitchEvent {
  const PitchEvent();
}

final class GetPitchEvent extends PitchEvent {
  const GetPitchEvent({required this.pitchId});

  final String pitchId;
}

final class StartPitchPollingEvent extends PitchEvent {
  final String pitchId;

  const StartPitchPollingEvent({required this.pitchId});
}

final class StopPitchPollingEvent extends PitchEvent {}
