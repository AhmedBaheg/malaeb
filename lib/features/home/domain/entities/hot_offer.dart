/// Domain entity representing a promotional pitch deal card.
class HotOffer {
  const HotOffer({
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
}
