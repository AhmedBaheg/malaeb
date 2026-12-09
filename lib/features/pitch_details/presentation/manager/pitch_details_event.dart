/// Base event for [PitchDetailsBloc].
sealed class PitchDetailsEvent {
  const PitchDetailsEvent();
}

/// Dispatched when the Pitch Details screen starts loading a pitch.
final class PitchDetailsStarted extends PitchDetailsEvent {
  const PitchDetailsStarted({this.pitchId = 'pitch_1'});

  final String pitchId;
}

/// Dispatched when the user taps one of the pitch gallery thumbnails.
final class PitchDetailsPhotoSelected extends PitchDetailsEvent {
  const PitchDetailsPhotoSelected(this.index);

  final int index;
}

/// Dispatched when the user selects a day/date option.
final class PitchDetailsDateSelected extends PitchDetailsEvent {
  const PitchDetailsDateSelected(this.index);

  final int index;
}

/// Dispatched when the user selects an available time slot.
final class PitchDetailsSlotSelected extends PitchDetailsEvent {
  const PitchDetailsSlotSelected(this.index);

  final int index;
}
