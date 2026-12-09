import '../../models/pitch_details_model.dart';

/// Remote data source contract reserved for future backend API integration.
abstract interface class PitchDetailsRemoteDataSource {
  Future<PitchDetailsModel> getPitchDetails({required String pitchId});
}
