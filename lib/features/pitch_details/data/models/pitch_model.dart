import 'package:malaeb/core/utils/endpoints.dart';
import 'package:malaeb/features/pitch_details/domain/entities/pitch_entity.dart';

import 'package:malaeb/features/pitch_details/data/models/pitch_location_model.dart';
import 'package:malaeb/features/pitch_details/data/models/pitch_schedule_model.dart';

class PitchModel {
  final String id;
  final String venueId;
  final String name;
  final String category;
  final String size;
  final double pricePerHour;
  final String currency;
  final String paymentMethod;
  final String address;
  final PitchLocationModel location;
  final List<String> photos;
  final List<PitchScheduleModel> schedule;

  const PitchModel({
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

  factory PitchModel.fromJson(Map<String, dynamic> json) {
    return PitchModel(
      id: json['id'] as String? ?? '',
      venueId: json['venueId'] as String? ?? '',
      name: json['name'] as String? ?? '',
      category: json['category'] as String? ?? 'outdoor',
      size: json['size'] as String? ?? '',
      pricePerHour: (json['pricePerHour'] as num?)?.toDouble() ?? 0.0,
      currency: json['currency'] as String? ?? 'EGP',
      paymentMethod: json['paymentMethod'] as String? ?? 'cash',
      address: json['address'] as String? ?? '',
      location: PitchLocationModel.fromJson(
        json['location'] as Map<String, dynamic>? ?? const {},
      ),
      photos: (json['photos'] as List<dynamic>? ?? const [])
          .map((photo) => Endpoints.resolveMediaUrl(photo as String))
          .toList(),
      schedule: (json['schedule'] as List<dynamic>? ?? const [])
          .map((item) => PitchScheduleModel.fromJson(
                item as Map<String, dynamic>,
              ))
          .toList(),
    );
  }

  factory PitchModel.fromEntity(PitchEntity entity) {
    return PitchModel(
      id: entity.id,
      venueId: entity.venueId,
      name: entity.name,
      category: entity.category,
      size: entity.size,
      pricePerHour: entity.pricePerHour,
      currency: entity.currency,
      paymentMethod: entity.paymentMethod,
      address: entity.address,
      location: PitchLocationModel.fromEntity(entity.location),
      photos: entity.photos,
      schedule: entity.schedule
          .map(PitchScheduleModel.fromEntity)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'venueId': venueId,
      'name': name,
      'category': category,
      'size': size,
      'pricePerHour': pricePerHour,
      'currency': currency,
      'paymentMethod': paymentMethod,
      'address': address,
      'location': location.toJson(),
      'photos': photos,
      'schedule': schedule.map((item) => item.toJson()).toList(),
    };
  }

  PitchEntity toEntity() {
    return PitchEntity(
      id: id,
      venueId: venueId,
      name: name,
      category: category,
      size: size,
      pricePerHour: pricePerHour,
      currency: currency,
      paymentMethod: paymentMethod,
      address: address,
      location: location.toEntity(),
      photos: photos,
      schedule: schedule.map((item) => item.toEntity()).toList(),
    );
  }
}
