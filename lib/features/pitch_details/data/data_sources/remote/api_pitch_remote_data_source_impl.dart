import 'package:injectable/injectable.dart';
import 'package:malaeb/core/services/api_service.dart';
import 'package:malaeb/core/utils/endpoints.dart';
import 'package:malaeb/features/pitch_details/data/data_sources/remote/api_pitch_remote_data_source.dart';
import 'package:malaeb/features/pitch_details/data/models/booking_model.dart';
import 'package:malaeb/features/pitch_details/data/models/pitch_model.dart';

@LazySingleton(as: ApiPitchRemoteDataSource)
class ApiPitchRemoteDataSourceImpl implements ApiPitchRemoteDataSource {
  const ApiPitchRemoteDataSourceImpl({
    required this._apiService,
  });

  final ApiService _apiService;

  @override
  Future<PitchModel> getPitch(String pitchId) async {
    final response = await _apiService.get(
      Endpoints.pitchDetailsEndpoint(pitchId),
    );

    return PitchModel.fromJson(
      response.data as Map<String, dynamic>,
    );
  }

  @override
  Future<BookingModel> bookPitch({required String pitchId, required String date, required String slotTime, String paymentMethod = "cash"}) async {

    final response = await _apiService.post(
      Endpoints.bookingsEndpoint,
      data: {
        'pitchId': pitchId,
        'date': date,
        'slotTime': slotTime,
        'paymentMethod': paymentMethod,
      },
    );
    return BookingModel.fromJson(response.data);
  }
}
