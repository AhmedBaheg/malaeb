import '../entities/home_data.dart';

/// Repository contract for loading home offers and pitch listings.
abstract interface class HomeRepository {
  Future<HomeData> getHomeData();
}
