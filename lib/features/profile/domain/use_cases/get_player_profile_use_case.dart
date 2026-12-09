import '../entities/player_profile.dart';
import '../repositories/profile_repository.dart';

/// Loads the current player's profile, stats, and upcoming booking.
class GetPlayerProfileUseCase {
  const GetPlayerProfileUseCase(this._repository);

  final ProfileRepository _repository;

  Future<PlayerProfile> call() => _repository.getPlayerProfile();
}
