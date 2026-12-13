import 'package:malaeb/core/result/result.dart';
import 'package:malaeb/features/pitch_details/domain/entities/pitch_entity.dart';

abstract class PitchRepo {
  Future<Result<PitchEntity>> getPitch(String pitchId);
}
