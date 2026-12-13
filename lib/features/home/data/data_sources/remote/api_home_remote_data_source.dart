import 'package:malaeb/features/home/data/models/category_pitches_model.dart';
import 'package:malaeb/features/home/data/models/hot_offer_model.dart';
import 'package:malaeb/features/home/domain/entities/pitch_category.dart';

abstract interface class ApiHomeRemoteDataSource {
  Future<List<HotOfferModel>> getFeaturedOffers();

  Future<CategoryPitchesModel> getPitches({
    required PitchCategory category,
  });
}
