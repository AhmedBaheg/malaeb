import '../../domain/repositories/onboard_repository.dart';
import '../data_sources/local/onboard_local_data_source.dart';

/// Repository implementation delegating to [OnboardLocalDataSource].
class OnboardRepositoryImpl implements OnboardRepository {
  const OnboardRepositoryImpl(this._localDataSource);

  final OnboardLocalDataSource _localDataSource;

  @override
  Future<void> markOnboardCompleted() {
    return _localDataSource.saveOnboardCompleted();
  }

  @override
  Future<bool> isOnboardCompleted() {
    return _localDataSource.isOnboardCompleted();
  }
}
