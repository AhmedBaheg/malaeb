import '../entities/pitch_details.dart';
import '../repositories/pitch_details_repository.dart';

/// Fetches full pitch details, photos, and schedules for a given pitch ID.
class GetPitchDetailsUseCase {
  const GetPitchDetailsUseCase(this._repository);

  final PitchDetailsRepository _repository;

  Future<PitchDetails> call({required String pitchId}) {
    return _repository.getPitchDetails(pitchId: pitchId);
  }
}
