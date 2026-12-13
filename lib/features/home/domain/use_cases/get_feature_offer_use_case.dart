import 'package:injectable/injectable.dart';
import 'package:malaeb/core/result/result.dart';
import 'package:malaeb/features/home/domain/entities/hot_offer_entity.dart';
import 'package:malaeb/features/home/domain/repo/home_repo.dart';

@lazySingleton
class GetFeatureOfferUseCase {
  final HomeRepo _homeRepo;

  GetFeatureOfferUseCase({required HomeRepo homeRepo})
      : _homeRepo = homeRepo;

  Future<Result<List<HotOfferEntity>>> call() {
    return _homeRepo.getFeaturedOffers();
  }
}
