import '../../models/player_profile_model.dart';

/// Remote data source contract reserved for future profile API integration.
abstract interface class ProfileRemoteDataSource {
  Future<PlayerProfileModel> getPlayerProfile();
}
