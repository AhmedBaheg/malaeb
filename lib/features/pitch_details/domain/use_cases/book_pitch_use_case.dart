import 'package:injectable/injectable.dart';
import 'package:malaeb/core/result/result.dart';
import 'package:malaeb/features/pitch_details/domain/entities/booking_entity.dart';
import 'package:malaeb/features/pitch_details/domain/repo/pitch_repo.dart';

@lazySingleton
class BookPitchUseCase {
  final PitchRepo _pitchRepo;

  BookPitchUseCase({required this._pitchRepo});

  Future<Result<BookingEntity>> call({
    required String pitchId,
    required String date,
    required String slotTime,
    String paymentMethod = "cash",
  }) async {
    return await _pitchRepo.bookPitch(
      pitchId: pitchId,
      date: date,
      slotTime: slotTime,
      paymentMethod: paymentMethod,
    );
  }
}
