import 'pitch_category.dart';

class PitchEntity {
  final String id;
  final String venueId;
  final String name;
  final PitchCategory category;
  final String size;
  final String location;
  final double distanceKm;
  final int pricePerHour;
  final String currency;
  final String nextFreeSlot;
  final String paymentMethod;
  final String coverPhoto;

  const PitchEntity({
    required this.id,
    required this.venueId,
    required this.name,
    required this.category,
    required this.size,
    required this.location,
    required this.distanceKm,
    required this.pricePerHour,
    required this.currency,
    required this.nextFreeSlot,
    required this.paymentMethod,
    required this.coverPhoto,
  });
}
