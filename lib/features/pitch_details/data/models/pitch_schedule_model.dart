import 'package:malaeb/features/pitch_details/data/models/pitch_slot_model.dart';
import 'package:malaeb/features/pitch_details/domain/entities/pitch_schedule_entity.dart';

class PitchScheduleModel {
  const PitchScheduleModel({
    required this.day,
    required this.date,
    required this.slots,
  });

  final String day;
  final String date;
  final List<PitchSlotModel> slots;

  factory PitchScheduleModel.fromJson(Map<String, dynamic> json) {
    return PitchScheduleModel(
      day: json['day'] as String,
      date: json['date'] as String,
      slots: (json['slots'] as List<dynamic>)
          .map(
            (slot) => PitchSlotModel.fromJson(
              slot as Map<String, dynamic>,
            ),
          )
          .toList(),
    );
  }

  factory PitchScheduleModel.fromEntity(PitchScheduleEntity entity) {
    return PitchScheduleModel(
      day: entity.day,
      date: entity.date,
      slots: entity.slots.map(PitchSlotModel.fromEntity).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'day': day,
      'date': date,
      'slots': slots.map((slot) => slot.toJson()).toList(),
    };
  }

  PitchScheduleEntity toEntity() {
    return PitchScheduleEntity(
      day: day,
      date: date,
      slots: slots.map((slot) => slot.toEntity()).toList(),
    );
  }
}
