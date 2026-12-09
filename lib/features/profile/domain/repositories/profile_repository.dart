import '../entities/player_profile.dart';

/// Repository contract for player profile data.
abstract interface class ProfileRepository {
  Future<PlayerProfile> getPlayerProfile();
}
