import '../../domain/entities/hot_offer.dart';

/// Data model for [HotOffer] supporting map serialization.
class HotOfferModel {
  const HotOfferModel({
    required this.id,
    required this.badgeTag,
    required this.title,
    required this.subtitle,
    required this.discountLabel,
    required this.paymentNote,
  });

  final String id;
  final String badgeTag;
  final String title;
  final String subtitle;
  final String discountLabel;
  final String paymentNote;

  factory HotOfferModel.fromMap(Map<String, dynamic> map) {
    return HotOfferModel(
      id: map['id'] as String? ?? '',
      badgeTag: map['badgeTag'] as String? ?? '',
      title: map['title'] as String? ?? '',
      subtitle: map['subtitle'] as String? ?? '',
      discountLabel: map['discountLabel'] as String? ?? '',
      paymentNote: map['paymentNote'] as String? ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'badgeTag': badgeTag,
      'title': title,
      'subtitle': subtitle,
      'discountLabel': discountLabel,
      'paymentNote': paymentNote,
    };
  }

  HotOffer toEntity() {
    return HotOffer(
      id: id,
      badgeTag: badgeTag,
      title: title,
      subtitle: subtitle,
      discountLabel: discountLabel,
      paymentNote: paymentNote,
    );
  }
}
