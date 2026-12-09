import '../../domain/entities/pitch_category.dart';
import '../../domain/entities/pitch_entity.dart';

/// Data model for [PitchEntity] supporting map serialization.
class PitchModel {
  const PitchModel({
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

  factory PitchModel.fromMap(Map<String, dynamic> map) {
    final categoryName = map['category'] as String? ?? 'outdoor';
    return PitchModel(
      id: map['id'] as String? ?? '',
      name: map['name'] as String? ?? '',
      locationAndDistance: map['locationAndDistance'] as String? ?? '',
      pricePerHour: map['pricePerHour'] as int? ?? 0,
      nextSlot: map['nextSlot'] as String? ?? '',
      paymentMethod: map['paymentMethod'] as String? ?? '',
      category: categoryName == 'indoor'
          ? PitchCategory.indoor
          : PitchCategory.outdoor,
      sizeLabel: map['sizeLabel'] as String? ?? '',
      imageAssetPath: map['imageAssetPath'] as String? ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'locationAndDistance': locationAndDistance,
      'pricePerHour': pricePerHour,
      'nextSlot': nextSlot,
      'paymentMethod': paymentMethod,
      'category': category.name,
      'sizeLabel': sizeLabel,
      'imageAssetPath': imageAssetPath,
    };
  }

  PitchEntity toEntity() {
    return PitchEntity(
      id: id,
      name: name,
      locationAndDistance: locationAndDistance,
      pricePerHour: pricePerHour,
      nextSlot: nextSlot,
      paymentMethod: paymentMethod,
      category: category,
      sizeLabel: sizeLabel,
      imageAssetPath: imageAssetPath,
    );
  }
}
