import '../../models/home_data_model.dart';

/// Remote data source contract reserved for future backend API integration.
abstract interface class HomeRemoteDataSource {
  Future<HomeDataModel> getHomeData();
}
