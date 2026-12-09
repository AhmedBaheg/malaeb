import '../entities/home_data.dart';
import '../repositories/home_repository.dart';

/// Loads featured deals and pitch listings for the home screen.
class GetHomeDataUseCase {
  const GetHomeDataUseCase(this._repository);

  final HomeRepository _repository;

  Future<HomeData> call() => _repository.getHomeData();
}
