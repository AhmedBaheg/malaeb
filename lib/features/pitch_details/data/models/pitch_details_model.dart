import '../../domain/entities/pitch_date_slot.dart';
import '../../domain/entities/pitch_details.dart';

/// Data model for [PitchTimeSlot].
class PitchTimeSlotModel {
  const PitchTimeSlotModel({
    required this.id,
    required this.timeLabel,
    required this.isBooked,
  });

  final String id;
  final String timeLabel;
  final bool isBooked;

  factory PitchTimeSlotModel.fromMap(Map<String, dynamic> map) {
    return PitchTimeSlotModel(
      id: map['id'] as String? ?? '',
      timeLabel: map['timeLabel'] as String? ?? '',
      isBooked: map['isBooked'] as bool? ?? false,
    );
  }

  PitchTimeSlot toEntity() =>
      PitchTimeSlot(id: id, timeLabel: timeLabel, isBooked: isBooked);
}

/// Data model for [PitchDateSchedule].
class PitchDateScheduleModel {
  const PitchDateScheduleModel({
    required this.id,
    required this.dayLabel,
    required this.dateLabel,
    required this.slots,
  });

  final String id;
  final String dayLabel;
  final String dateLabel;
  final List<PitchTimeSlotModel> slots;

  factory PitchDateScheduleModel.fromMap(Map<String, dynamic> map) {
    final rawSlots = map['slots'] as List<dynamic>? ?? const [];
    return PitchDateScheduleModel(
      id: map['id'] as String? ?? '',
      dayLabel: map['dayLabel'] as String? ?? '',
      dateLabel: map['dateLabel'] as String? ?? '',
      slots: rawSlots
          .whereType<Map<String, dynamic>>()
          .map(PitchTimeSlotModel.fromMap)
          .toList(),
    );
  }

  PitchDateSchedule toEntity() => PitchDateSchedule(
    id: id,
    dayLabel: dayLabel,
    dateLabel: dateLabel,
    slots: slots.map((slot) => slot.toEntity()).toList(),
  );
}

/// Data model for [PitchDetails] supporting map serialization.
class PitchDetailsModel {
  const PitchDetailsModel({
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
  final List<PitchDateScheduleModel> schedules;

  factory PitchDetailsModel.fromMap(Map<String, dynamic> map) {
    final rawGallery = map['galleryImages'] as List<dynamic>? ?? const [];
    final rawSchedules = map['schedules'] as List<dynamic>? ?? const [];
    return PitchDetailsModel(
      id: map['id'] as String? ?? '',
      name: map['name'] as String? ?? '',
      fullAddress: map['fullAddress'] as String? ?? '',
      pricePerHour: map['pricePerHour'] as int? ?? 0,
      paymentMethod: map['paymentMethod'] as String? ?? '',
      isOutdoor: map['isOutdoor'] as bool? ?? true,
      sizeLabel: map['sizeLabel'] as String? ?? '',
      galleryImages: rawGallery.whereType<String>().toList(),
      schedules: rawSchedules
          .whereType<Map<String, dynamic>>()
          .map(PitchDateScheduleModel.fromMap)
          .toList(),
    );
  }

  PitchDetails toEntity() => PitchDetails(
    id: id,
    name: name,
    fullAddress: fullAddress,
    pricePerHour: pricePerHour,
    paymentMethod: paymentMethod,
    isOutdoor: isOutdoor,
    sizeLabel: sizeLabel,
    galleryImages: galleryImages,
    schedules: schedules.map((item) => item.toEntity()).toList(),
  );
}
