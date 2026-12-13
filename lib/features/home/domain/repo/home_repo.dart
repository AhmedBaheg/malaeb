import 'package:malaeb/core/result/result.dart';
import 'package:malaeb/features/home/domain/entities/category_pitches_entity.dart';
import 'package:malaeb/features/home/domain/entities/hot_offer_entity.dart';
import 'package:malaeb/features/home/domain/entities/pitch_category.dart';

abstract interface class HomeRepo {
  Future<Result<List<HotOfferEntity>>> getFeaturedOffers();

  Future<Result<CategoryPitchesEntity>> getPitches({
    required PitchCategory category,
  });
}
