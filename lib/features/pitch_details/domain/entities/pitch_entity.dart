import 'package:malaeb/features/pitch_details/domain/entities/pitch_location_entity.dart';
import 'package:malaeb/features/pitch_details/domain/entities/pitch_schedule_entity.dart';

class PitchEntity {
  final String id;
  final String venueId;
  final String name;
  final String category;
  final String size;
  final double pricePerHour;
  final String currency;
  final String paymentMethod;
  final String address;
  final PitchLocationEntity location;
  final List<String> photos;
  final List<PitchScheduleEntity> schedule;

  const PitchEntity({
    required this.id,
    required this.venueId,
    required this.name,
    required this.category,
    required this.size,
    required this.pricePerHour,
    required this.currency,
    required this.paymentMethod,
    required this.address,
    required this.location,
    required this.photos,
    required this.schedule,
  });
}
