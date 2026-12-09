import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/pitch_date_slot.dart';
import '../../domain/use_cases/get_pitch_details_use_case.dart';
import 'pitch_details_event.dart';
import 'pitch_details_state.dart';

/// Manages pitch details loading, photo gallery, date, and slot selection.
class PitchDetailsBloc extends Bloc<PitchDetailsEvent, PitchDetailsState> {
  PitchDetailsBloc(this._getPitchDetailsUseCase)
    : super(const PitchDetailsInitial()) {
    on<PitchDetailsStarted>(_onStarted);
    on<PitchDetailsPhotoSelected>(_onPhotoSelected);
    on<PitchDetailsDateSelected>(_onDateSelected);
    on<PitchDetailsSlotSelected>(_onSlotSelected);
  }

  final GetPitchDetailsUseCase _getPitchDetailsUseCase;

  int _firstFreeSlotIndex(PitchDateSchedule schedule) {
    final index = schedule.slots.indexWhere((slot) => !slot.isBooked);
    return index >= 0 ? index : 0;
  }

  Future<void> _onStarted(
    PitchDetailsStarted event,
    Emitter<PitchDetailsState> emit,
  ) async {
    emit(const PitchDetailsLoading());
    try {
      final details = await _getPitchDetailsUseCase(pitchId: event.pitchId);
      final initialSlotIndex = _firstFreeSlotIndex(details.schedules.first);
      emit(
        PitchDetailsLoaded(
          details: details,
          selectedPhotoIndex: 0,
          selectedDateIndex: 0,
          selectedSlotIndex: initialSlotIndex,
        ),
      );
    } catch (error) {
      emit(PitchDetailsError(error.toString()));
    }
  }

  void _onPhotoSelected(
    PitchDetailsPhotoSelected event,
    Emitter<PitchDetailsState> emit,
  ) {
    final current = state;
    if (current is! PitchDetailsLoaded) return;
    emit(current.copyWith(selectedPhotoIndex: event.index));
  }

  void _onDateSelected(
    PitchDetailsDateSelected event,
    Emitter<PitchDetailsState> emit,
  ) {
    final current = state;
    if (current is! PitchDetailsLoaded) return;
    final nextSchedule = current.details.schedules[event.index];
    emit(
      current.copyWith(
        selectedDateIndex: event.index,
        selectedSlotIndex: _firstFreeSlotIndex(nextSchedule),
      ),
    );
  }

  void _onSlotSelected(
    PitchDetailsSlotSelected event,
    Emitter<PitchDetailsState> emit,
  ) {
    final current = state;
    if (current is! PitchDetailsLoaded) return;
    final slot = current.selectedSchedule.slots[event.index];
    if (slot.isBooked) return;
    emit(current.copyWith(selectedSlotIndex: event.index));
  }
}
