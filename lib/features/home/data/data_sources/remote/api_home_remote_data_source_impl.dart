import 'package:injectable/injectable.dart';
import 'package:malaeb/core/services/api_service.dart';
import 'package:malaeb/core/utils/endpoints.dart';
import 'package:malaeb/features/home/data/data_sources/remote/api_home_remote_data_source.dart';
import 'package:malaeb/features/home/data/models/category_pitches_model.dart';

import 'package:malaeb/features/home/data/models/hot_offer_model.dart';
import 'package:malaeb/features/home/domain/entities/pitch_category.dart';

@LazySingleton(as: ApiHomeRemoteDataSource)
class ApiHomeRemoteDataSourceImpl implements ApiHomeRemoteDataSource {
  final ApiService _apiService;

  ApiHomeRemoteDataSourceImpl({required this._apiService});

  @override
  Future<List<HotOfferModel>> getFeaturedOffers() async {
    final response = await _apiService.get(Endpoints.offersEndpoint);
    final responseData = Map<String, dynamic>.from(response.data as Map);
    final offersJson = responseData['offers'] as List? ?? const [];

    return offersJson
        .map(
          (offer) => HotOfferModel.fromJson(
            Map<String, dynamic>.from(offer as Map),
          ),
        )
        .toList();
  }

  @override
  Future<CategoryPitchesModel> getPitches({
    required PitchCategory category,
  }) async {
    final response = await _apiService.get(
      Endpoints.pitchesEndpoint,
      queryParameters: {'category': category.name},
    );

    final responseData = Map<String, dynamic>.from(response.data as Map);
    return CategoryPitchesModel.fromJson(responseData);
  }
}
