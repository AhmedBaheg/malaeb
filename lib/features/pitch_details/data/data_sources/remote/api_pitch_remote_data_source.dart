import 'package:malaeb/features/pitch_details/data/models/pitch_model.dart';

abstract class ApiPitchRemoteDataSource {
  Future<PitchModel> getPitch(String pitchId);
}
