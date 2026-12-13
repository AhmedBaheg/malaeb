import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:malaeb/core/result/result.dart';
import 'package:malaeb/features/pitch_details/domain/entities/booking_entity.dart';
import 'package:malaeb/features/pitch_details/domain/entities/pitch_entity.dart';
import 'package:malaeb/features/pitch_details/domain/use_cases/get_pitch_details_use_case.dart';
import 'package:meta/meta.dart';

part 'pitch_event.dart';
part 'pitch_state.dart';

@injectable
class PitchBloc extends Bloc<PitchEvent, PitchState> {
  final GetPitchDetailsUseCase _getPitchDetailsUseCase;

  Timer? _pollingTimer;
  bool _isFetching = false;

  PitchBloc({required this._getPitchDetailsUseCase}) : super(PitchInitialState()) {
    on<GetPitchEvent>(_onGetPitch);
    on<StartPitchPollingEvent>(_onStartPolling);
    on<StopPitchPollingEvent>(_onStopPolling);
  }

  Future<void> _onGetPitch(
      GetPitchEvent event,
      Emitter<PitchState> emit,
      ) async {
    if (_isFetching) return;

    _isFetching = true;

    final isFirstLoad = state is PitchInitialState ||
        state is PitchLoadingState;

    if (isFirstLoad) {
      emit(PitchLoadingState());
    }

    try {
      final result = await _getPitchDetailsUseCase(event.pitchId);

      if (result is Success<PitchEntity>) {
        emit(PitchSuccessState(pitch: result.data));
      } else if (result is Failure<PitchEntity>) {
        if (isFirstLoad) {
          emit(PitchFailureState(errorMessage: result.errorMessage));
        }
      }
    } catch (e) {
      if (isFirstLoad) {
        emit(PitchFailureState(errorMessage: e.toString()));
      }
    } finally {
      _isFetching = false;
    }
  }

  Future<void> _onStartPolling(
      StartPitchPollingEvent event,
      Emitter<PitchState> emit,
      ) async {
    _pollingTimer?.cancel();

    add(GetPitchEvent(pitchId: event.pitchId));

    _pollingTimer = Timer.periodic(
      const Duration(seconds: 2),
          (_) {
        if (!isClosed && !_isFetching) {
          add(GetPitchEvent(pitchId: event.pitchId));
        }
      },
    );
  }

  void _onStopPolling(
      StopPitchPollingEvent event,
      Emitter<PitchState> emit,
      ) {
    _pollingTimer?.cancel();
    _pollingTimer = null;
  }

  @override
  Future<void> close() {
    _pollingTimer?.cancel();
    return super.close();
  }
}
