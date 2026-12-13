import 'package:malaeb/features/home/domain/entities/hot_offer_entity.dart';

class HotOfferModel {
  const HotOfferModel({
    required this.id,
    required this.badge,
    required this.title,
    required this.subtitle,
    required this.discountPercent,
    required this.paymentMethod,
  });

  final String id;
  final String badge;
  final String title;
  final String subtitle;
  final int discountPercent;
  final String paymentMethod;

  factory HotOfferModel.fromJson(Map<String, dynamic> json) {
    return HotOfferModel(
      id: json['id'] as String? ?? '',
      badge: json['badge'] as String? ?? '',
      title: json['title'] as String? ?? '',
      subtitle: json['subtitle'] as String? ?? '',
      discountPercent: (json['discountPercent'] as num?)?.toInt() ?? 0,
      paymentMethod: json['paymentMethod'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'badge': badge,
      'title': title,
      'subtitle': subtitle,
      'discountPercent': discountPercent,
      'paymentMethod': paymentMethod,
    };
  }

  factory HotOfferModel.fromEntity(HotOfferEntity entity) {
    return HotOfferModel(
      id: entity.id,
      badge: entity.badge,
      title: entity.title,
      subtitle: entity.subtitle,
      discountPercent: entity.discountPercent,
      paymentMethod: entity.paymentMethod,
    );
  }

  HotOfferEntity toEntity() {
    return HotOfferEntity(
      id: id,
      badge: badge,
      title: title,
      subtitle: subtitle,
      discountPercent: discountPercent,
      paymentMethod: paymentMethod,
    );
  }
}
