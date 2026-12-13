class HotOfferEntity {
  const HotOfferEntity({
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
}
