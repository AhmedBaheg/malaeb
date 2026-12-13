import 'package:malaeb/core/utils/endpoints.dart';

import '../../domain/entities/pitch_category.dart';
import '../../domain/entities/pitch_entity.dart';

class PitchModel {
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

  const PitchModel({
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

  factory PitchModel.fromJson(Map<String, dynamic> json) {
    return PitchModel(
      id: json['id'] as String? ?? '',
      venueId: json['venueId'] as String? ?? '',
      name: json['name'] as String? ?? '',
      category: PitchCategory.fromJson(json['category'] as String?),
      size: json['size'] as String? ?? '',
      location: json['location'] as String? ?? '',
      distanceKm: (json['distanceKm'] as num?)?.toDouble() ?? 0.0,
      pricePerHour: (json['pricePerHour'] as num?)?.toInt() ?? 0,
      currency: json['currency'] as String? ?? '',
      nextFreeSlot: json['nextFreeSlot'] as String? ?? '',
      paymentMethod: json['paymentMethod'] as String? ?? '',
      coverPhoto: Endpoints.resolveMediaUrl(
        json['coverPhoto'] as String? ?? '',
      ),
    );
  }

  factory PitchModel.fromEntity(PitchEntity entity) {
    return PitchModel(
      id: entity.id,
      venueId: entity.venueId,
      name: entity.name,
      category: entity.category,
      size: entity.size,
      location: entity.location,
      distanceKm: entity.distanceKm,
      pricePerHour: entity.pricePerHour,
      currency: entity.currency,
      nextFreeSlot: entity.nextFreeSlot,
      paymentMethod: entity.paymentMethod,
      coverPhoto: entity.coverPhoto,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'venueId': venueId,
      'name': name,
      'category': category.name,
      'size': size,
      'location': location,
      'distanceKm': distanceKm,
      'pricePerHour': pricePerHour,
      'currency': currency,
      'nextFreeSlot': nextFreeSlot,
      'paymentMethod': paymentMethod,
      'coverPhoto': coverPhoto,
    };
  }

  PitchEntity toEntity() {
    return PitchEntity(
      id: id,
      venueId: venueId,
      name: name,
      category: category,
      size: size,
      location: location,
      distanceKm: distanceKm,
      pricePerHour: pricePerHour,
      currency: currency,
      nextFreeSlot: nextFreeSlot,
      paymentMethod: paymentMethod,
      coverPhoto: coverPhoto,
    );
  }
}
