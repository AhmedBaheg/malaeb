
import 'package:malaeb/features/pitch_details/domain/entities/pitch_slot_entity.dart';

class PitchSlotModel {
  final String time;
  final String status;

  const PitchSlotModel({
    required this.time,
    required this.status,
  });

  factory PitchSlotModel.fromJson(Map<String, dynamic> json) {
    return PitchSlotModel(
      time: json['time'] as String,
      status: json['status'] as String,
    );
  }

  factory PitchSlotModel.fromEntity(PitchSlotEntity entity) {
    return PitchSlotModel(
      time: entity.time,
      status: entity.status,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'time': time,
      'status': status,
    };
  }

  PitchSlotEntity toEntity() {
    return PitchSlotEntity(
      time: time,
      status: status,
    );
  }
}
