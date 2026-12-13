part of 'book_pitch_bloc.dart';

@immutable
sealed class BookPitchState {
  const BookPitchState();
}

final class BookPitchInitial extends BookPitchState {
  const BookPitchInitial();
}

final class BookPitchLoadingState extends BookPitchState {
  const BookPitchLoadingState();
}
final class BookPitchSuccessState extends BookPitchState {
  final BookingEntity bookingEntity;

  const BookPitchSuccessState({required this.bookingEntity});
}
final class BookPitchFailureState extends BookPitchState {
  const BookPitchFailureState({required this.errorMessage});
  final String errorMessage;
}
