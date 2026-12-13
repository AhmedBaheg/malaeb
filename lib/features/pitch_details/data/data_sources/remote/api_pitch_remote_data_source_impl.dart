import 'package:injectable/injectable.dart';
import 'package:malaeb/core/services/api_service.dart';
import 'package:malaeb/core/utils/endpoints.dart';
import 'package:malaeb/features/pitch_details/data/data_sources/remote/api_pitch_remote_data_source.dart';
import 'package:malaeb/features/pitch_details/data/models/pitch_model.dart';

@LazySingleton(as: ApiPitchRemoteDataSource)
class ApiPitchRemoteDataSourceImpl implements ApiPitchRemoteDataSource {
  const ApiPitchRemoteDataSourceImpl({
    required ApiService apiService,
  }) : _apiService = apiService;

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
}
