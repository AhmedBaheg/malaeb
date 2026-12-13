import 'package:malaeb/features/pitch_details/data/models/booking_model.dart';
import 'package:malaeb/features/pitch_details/data/models/pitch_model.dart';

abstract class ApiPitchRemoteDataSource {
  Future<PitchModel> getPitch(String pitchId);

  Future<BookingModel> bookPitch({
    required String pitchId,
    required String date,
    required String slotTime,
    String paymentMethod = "cash",
  });
}
