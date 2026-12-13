import 'package:malaeb/features/pitch_details/domain/entities/pitch_slot_entity.dart';

class PitchScheduleEntity {
  final String day;
  final String date;
  final List<PitchSlotEntity> slots;

  const PitchScheduleEntity({
    required this.day,
    required this.date,
    required this.slots,
  });
}