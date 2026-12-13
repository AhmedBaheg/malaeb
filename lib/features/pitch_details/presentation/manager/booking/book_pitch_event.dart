part of 'book_pitch_bloc.dart';

@immutable
sealed class BookPitchEvent {
  const BookPitchEvent();
}

final class BookingPitchEvent extends BookPitchEvent {

  final String pitchId;
  final String date;
  final String slotTime;
  final String paymentMethod;

  const BookingPitchEvent({
    required this.pitchId,
    required this.date,
    required this.slotTime,
    this.paymentMethod = "cash",
  });
}
