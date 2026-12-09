import '../entities/pitch_details.dart';

/// Repository contract for loading pitch details and booking availability.
abstract interface class PitchDetailsRepository {
  Future<PitchDetails> getPitchDetails({required String pitchId});
}
