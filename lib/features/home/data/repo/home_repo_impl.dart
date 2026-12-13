import 'package:injectable/injectable.dart';
import 'package:malaeb/core/error/api_exception.dart';
import 'package:malaeb/core/result/result.dart';
import 'package:malaeb/features/home/data/data_sources/remote/api_home_remote_data_source.dart';
import 'package:malaeb/features/home/domain/entities/category_pitches_entity.dart';
import 'package:malaeb/features/home/domain/entities/hot_offer_entity.dart';
import 'package:malaeb/features/home/domain/entities/pitch_category.dart';
import 'package:malaeb/features/home/domain/repo/home_repo.dart';

@LazySingleton(as: HomeRepo)
class HomeRepoImpl implements HomeRepo {
  final ApiHomeRemoteDataSource _remoteDataSource;

  const HomeRepoImpl({required ApiHomeRemoteDataSource remoteDataSource})
      : _remoteDataSource = remoteDataSource;

  @override
  Future<Result<List<HotOfferEntity>>> getFeaturedOffers() async {
    try {
      final offers = await _remoteDataSource.getFeaturedOffers();
      return Success(data: offers.map((offer) => offer.toEntity()).toList());
    } on ApiException catch (error) {
      return Failure(
        errorMessage: error.message,
        statusCode: error.statusCode,
      );
    } catch (error) {
      return Failure(errorMessage: error.toString());
    }
  }

  @override
  Future<Result<CategoryPitchesEntity>> getPitches({
    required PitchCategory category,
  }) async {
    try {
      final pitches = await _remoteDataSource.getPitches(category: category);
      return Success(data: pitches.toEntity());
    } on ApiException catch (error) {
      return Failure(
        errorMessage: error.message,
        statusCode: error.statusCode,
      );
    } catch (error) {
      return Failure(errorMessage: error.toString());
    }
  }
}
