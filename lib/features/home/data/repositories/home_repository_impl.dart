import '../../domain/entities/home_data.dart';
import '../../domain/repositories/home_repository.dart';
import '../data_sources/local/mock_home_local_data_source.dart';

/// Repository implementation using [HomeLocalDataSource] (currently mock).
class HomeRepositoryImpl implements HomeRepository {
  const HomeRepositoryImpl(this._localDataSource);

  final HomeLocalDataSource _localDataSource;

  @override
  Future<HomeData> getHomeData() async {
    final model = await _localDataSource.getHomeData();
    return model.toEntity();
  }
}
