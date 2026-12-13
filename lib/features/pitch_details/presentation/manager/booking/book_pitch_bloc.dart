import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:malaeb/core/result/result.dart';
import 'package:malaeb/features/pitch_details/domain/entities/booking_entity.dart';
import 'package:malaeb/features/pitch_details/domain/use_cases/book_pitch_use_case.dart';
import 'package:meta/meta.dart';

part 'book_pitch_event.dart';
part 'book_pitch_state.dart';

@injectable
class BookPitchBloc extends Bloc<BookPitchEvent, BookPitchState> {

  final BookPitchUseCase _bookPitchUseCase;

  BookPitchBloc({required this._bookPitchUseCase}) : super(BookPitchInitial()) {
    on<BookingPitchEvent>(_onBookingPitch);
  }

  Future<void> _onBookingPitch(
      BookingPitchEvent event,
      Emitter<BookPitchState> emit,
      ) async {
    emit(BookPitchLoadingState());

    try {
      final result = await _bookPitchUseCase(
        pitchId: event.pitchId,
        date: event.date,
        slotTime: event.slotTime,
        paymentMethod: event.paymentMethod,
      );
      if (result is Success<BookingEntity>) {
        emit(BookPitchSuccessState(bookingEntity: result.data));
      } else if (result is Failure<BookingEntity>) {
        emit(BookPitchFailureState(errorMessage: result.errorMessage));
      }
    } catch (e) {
      emit(BookPitchFailureState(errorMessage: e.toString()));
    }
  }
}
