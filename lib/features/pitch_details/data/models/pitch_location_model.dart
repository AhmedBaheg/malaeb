
import 'package:malaeb/features/pitch_details/domain/entities/pitch_location_entity.dart';

class PitchLocationModel {
  final String address;
  final double distanceKm;
  final double lat;
  final double lng;

  const PitchLocationModel({
    required this.address,
    required this.distanceKm,
    required this.lat,
    required this.lng,
  });

  factory PitchLocationModel.fromJson(Map<String, dynamic> json) {
    return PitchLocationModel(
      address: json['address'] as String,
      distanceKm: (json['distanceKm'] as num).toDouble(),
      lat: (json['lat'] as num).toDouble(),
      lng: (json['lng'] as num).toDouble(),
    );
  }

  factory PitchLocationModel.fromEntity(PitchLocationEntity entity) {
    return PitchLocationModel(
      address: entity.address,
      distanceKm: entity.distanceKm,
      lat: entity.lat,
      lng: entity.lng,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'address': address,
      'distanceKm': distanceKm,
      'lat': lat,
      'lng': lng,
    };
  }

  PitchLocationEntity toEntity() {
    return PitchLocationEntity(
      address: address,
      distanceKm: distanceKm,
      lat: lat,
      lng: lng,
    );
  }
}
