import '../../domain/entities/player_profile.dart';
import '../../domain/repositories/profile_repository.dart';
import '../data_sources/local/mock_profile_local_data_source.dart';

/// Repository implementation delegating profile reads to [ProfileLocalDataSource].
class ProfileRepositoryImpl implements ProfileRepository {
  const ProfileRepositoryImpl(this._localDataSource);

  final ProfileLocalDataSource _localDataSource;

  @override
  Future<PlayerProfile> getPlayerProfile() async {
    final model = await _localDataSource.getPlayerProfile();
    return model.toEntity();
  }
}
