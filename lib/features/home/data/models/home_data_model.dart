import '../../domain/entities/home_data.dart';
import 'hot_offer_model.dart';
import 'pitch_model.dart';

/// Data model for [HomeData] aggregating header, offer, and pitch listings.
class HomeDataModel {
  const HomeDataModel({
    required this.cityLabel,
    required this.dealsCount,
    required this.featuredOffer,
    required this.pitches,
  });

  final String cityLabel;
  final int dealsCount;
  final HotOfferModel featuredOffer;
  final List<PitchModel> pitches;

  factory HomeDataModel.fromMap(Map<String, dynamic> map) {
    final rawPitches = map['pitches'] as List<dynamic>? ?? const [];
    return HomeDataModel(
      cityLabel: map['cityLabel'] as String? ?? '',
      dealsCount: map['dealsCount'] as int? ?? 0,
      featuredOffer: HotOfferModel.fromMap(
        map['featuredOffer'] as Map<String, dynamic>? ?? const {},
      ),
      pitches: rawPitches
          .whereType<Map<String, dynamic>>()
          .map(PitchModel.fromMap)
          .toList(),
    );
  }

  HomeData toEntity() {
    return HomeData(
      cityLabel: cityLabel,
      dealsCount: dealsCount,
      featuredOffer: featuredOffer.toEntity(),
      pitches: pitches.map((item) => item.toEntity()).toList(),
    );
  }
}
