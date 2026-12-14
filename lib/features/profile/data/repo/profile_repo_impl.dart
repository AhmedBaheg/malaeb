import 'package:injectable/injectable.dart';
import 'package:malaeb/core/error/api_exception.dart';
import 'package:malaeb/core/result/result.dart';
import 'package:malaeb/features/profile/data/data_source/remote/api_profile_remote_data_source.dart';
import 'package:malaeb/features/profile/domain/entities/profile_entity.dart';
import 'package:malaeb/features/profile/domain/repo/profile_repo.dart';

@LazySingleton(as: ProfileRepo)
class ProfileRepoImpl implements ProfileRepo {
  final ApiProfileRemoteDataSource _apiProfileRemoteDataSource;

  ProfileRepoImpl({
    required this._apiProfileRemoteDataSource,
  });

  @override
  Future<Result<ProfileEntity>> getProfile() async {
    try {
      final response = await _apiProfileRemoteDataSource.getProfile();
      return Success(data: response.toEntity());
    } on ApiException catch (e) {
      return Failure(errorMessage: e.message, statusCode: e.statusCode);
    } catch (e) {
      return Failure(errorMessage: e.toString());
    }
  }
}
