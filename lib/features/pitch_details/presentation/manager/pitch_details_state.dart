import '../../domain/entities/pitch_date_slot.dart';
import '../../domain/entities/pitch_details.dart';

/// Base state for [PitchDetailsBloc].
sealed class PitchDetailsState {
  const PitchDetailsState();
}

/// Initial state before pitch details have been requested.
final class PitchDetailsInitial extends PitchDetailsState {
  const PitchDetailsInitial();
}

/// Emitted while loading pitch details (2-second shimmer state).
final class PitchDetailsLoading extends PitchDetailsState {
  const PitchDetailsLoading();
}

/// Emitted when pitch details, gallery, date, and slot selections are ready.
final class PitchDetailsLoaded extends PitchDetailsState {
  const PitchDetailsLoaded({
    required this.details,
    required this.selectedPhotoIndex,
    required this.selectedDateIndex,
    required this.selectedSlotIndex,
  });

  final PitchDetails details;
  final int selectedPhotoIndex;
  final int selectedDateIndex;
  final int selectedSlotIndex;

  PitchDateSchedule get selectedSchedule =>
      details.schedules[selectedDateIndex];

  PitchTimeSlot get selectedSlot => selectedSchedule.slots[selectedSlotIndex];

  PitchDetailsLoaded copyWith({
    int? selectedPhotoIndex,
    int? selectedDateIndex,
    int? selectedSlotIndex,
  }) {
    return PitchDetailsLoaded(
      details: details,
      selectedPhotoIndex: selectedPhotoIndex ?? this.selectedPhotoIndex,
      selectedDateIndex: selectedDateIndex ?? this.selectedDateIndex,
      selectedSlotIndex: selectedSlotIndex ?? this.selectedSlotIndex,
    );
  }
}

/// Emitted if loading pitch details fails.
final class PitchDetailsError extends PitchDetailsState {
  const PitchDetailsError(this.message);

  final String message;
}
