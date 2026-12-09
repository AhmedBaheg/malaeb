import '../../domain/entities/pitch_details.dart';
import '../../domain/repositories/pitch_details_repository.dart';
import '../data_sources/local/mock_pitch_details_local_data_source.dart';

/// Repository implementation delegating to [PitchDetailsLocalDataSource] (mock).
class PitchDetailsRepositoryImpl implements PitchDetailsRepository {
  const PitchDetailsRepositoryImpl(this._localDataSource);

  final PitchDetailsLocalDataSource _localDataSource;

  @override
  Future<PitchDetails> getPitchDetails({required String pitchId}) async {
    final model = await _localDataSource.getPitchDetails(pitchId: pitchId);
    return model.toEntity();
  }
}
