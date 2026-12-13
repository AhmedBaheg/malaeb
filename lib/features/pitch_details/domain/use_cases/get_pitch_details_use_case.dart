import 'package:injectable/injectable.dart';
import 'package:malaeb/core/result/result.dart';
import 'package:malaeb/features/pitch_details/domain/entities/pitch_entity.dart';
import 'package:malaeb/features/pitch_details/domain/repo/pitch_repo.dart';

@lazySingleton
class GetPitchDetailsUseCase {
  GetPitchDetailsUseCase({required this._pitchRepo});

  final PitchRepo _pitchRepo;

  Future<Result<PitchEntity>> call(String pitchId) {
    return _pitchRepo.getPitch(pitchId);
  }
}
