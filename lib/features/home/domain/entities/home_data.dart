import 'hot_offer.dart';
import 'pitch_entity.dart';

/// Aggregated domain payload displayed on the home feed.
class HomeData {
  const HomeData({
    required this.cityLabel,
    required this.dealsCount,
    required this.featuredOffer,
    required this.pitches,
  });

  final String cityLabel;
  final int dealsCount;
  final HotOffer featuredOffer;
  final List<PitchEntity> pitches;
}
