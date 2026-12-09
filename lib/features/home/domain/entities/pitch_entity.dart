import 'pitch_category.dart';

/// Domain entity representing a football pitch available for booking.
class PitchEntity {
  const PitchEntity({
    required this.id,
    required this.name,
    required this.locationAndDistance,
    required this.pricePerHour,
    required this.nextSlot,
    required this.paymentMethod,
    required this.category,
    required this.sizeLabel,
    required this.imageAssetPath,
  });

  final String id;
  final String name;
  final String locationAndDistance;
  final int pricePerHour;
  final String nextSlot;
  final String paymentMethod;
  final PitchCategory category;
  final String sizeLabel;
  final String imageAssetPath;
}
