import 'pitch_date_slot.dart';

/// Domain entity holding full pitch gallery, pricing, and schedule details.
class PitchDetails {
  const PitchDetails({
    required this.id,
    required this.name,
    required this.fullAddress,
    required this.pricePerHour,
    required this.paymentMethod,
    required this.isOutdoor,
    required this.sizeLabel,
    required this.galleryImages,
    required this.schedules,
  });

  final String id;
  final String name;
  final String fullAddress;
  final int pricePerHour;
  final String paymentMethod;
  final bool isOutdoor;
  final String sizeLabel;
  final List<String> galleryImages;
  final List<PitchDateSchedule> schedules;
}
