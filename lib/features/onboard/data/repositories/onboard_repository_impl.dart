import 'package:injectable/injectable.dart';
import 'package:malaeb/core/error/api_exception.dart';
import 'package:malaeb/core/result/result.dart';
import 'package:malaeb/features/onboard/data/data_sources/local/onboard_local_data_source.dart';
import 'package:malaeb/features/onboard/domain/repositories/onboard_repository.dart';

/// Repository implementation delegating to [OnboardLocalDataSource].
@LazySingleton(as: OnboardRepository)
class OnboardRepositoryImpl implements OnboardRepository {
  final OnboardLocalDataSource _localDataSource;

  const OnboardRepositoryImpl({required this._localDataSource});

  @override
  Future<Result<void>> markOnboardCompleted() async {
    try {
      await _localDataSource.saveOnboardCompleted();
      return const Success(data: null);
    } on ApiException catch (e) {
      return Failure(errorMessage: e.message, statusCode: e.statusCode);
    } catch (e) {
      return Failure(errorMessage: e.toString());
    }
  }

  @override
  Future<Result<bool>> isOnboardCompleted() async {
    try {
      final completed = await _localDataSource.isOnboardCompleted();
      return Success(data: completed);
    } on ApiException catch (e) {
      return Failure(errorMessage: e.message, statusCode: e.statusCode);
    } catch (e) {
      return Failure(errorMessage: e.toString());
    }
  }
}
