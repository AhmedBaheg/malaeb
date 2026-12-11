import 'package:injectable/injectable.dart';
import 'package:malaeb/core/error/api_exception.dart';
import 'package:malaeb/core/result/result.dart';
import 'package:malaeb/core/services/api_service.dart';
import 'package:malaeb/features/auth/data/data_sources/remote/auth_remote_data_source.dart';
import 'package:malaeb/features/auth/domain/entities/auth_user_entity.dart';
import 'package:malaeb/features/auth/domain/repo/auth_repo.dart';

import '../data_sources/local/auth_local_data_source.dart';

@LazySingleton(as: AuthRepo)
class AuthRepoImpl implements AuthRepo {
  const AuthRepoImpl({
    required this.authRemoteDataSource,
    required this.authLocalDataSource,
    required this.apiService,
  });

  final AuthLocalDataSource authLocalDataSource;
  final AuthRemoteDataSource authRemoteDataSource;
  final ApiService apiService;

  @override
  Future<Result<AuthUserEntity>> signIn({
    required String phoneNumber,
    required String password,
  }) async {
    try {
      final model = await authRemoteDataSource.signIn(
        phoneNumber: phoneNumber,
        password: password,
      );
      await authLocalDataSource.saveToken(model.token);
      apiService.updateToken(model.token);

      return Success(data: model.toEntity());
    } on ApiException catch (e) {
      return Failure(errorMessage: e.message, statusCode: e.statusCode);
    } catch (e) {
      return Failure(errorMessage: e.toString());
    }
  }

  @override
  Future<Result<AuthUserEntity>> createAccount({
    required String fullName,
    required String phoneNumber,
    required String password,
  }) async {
    try {
      final model = await authRemoteDataSource.createAccount(
        fullName: fullName,
        phoneNumber: phoneNumber,
        password: password,
      );

      await authLocalDataSource.saveToken(model.token);
      apiService.updateToken(model.token);

      return Success(data: model.toEntity());
    } on ApiException catch (e) {
      return Failure(errorMessage: e.message, statusCode: e.statusCode);
    } catch (e) {
      return Failure(errorMessage: e.toString());
    }
  }

  @override
  Future<Result<void>> signOut() async {
    try {
      await authRemoteDataSource.signOut();
      return Success(data: null);
    } on ApiException catch (e) {
      return Failure(errorMessage: e.message, statusCode: e.statusCode);
    } catch (e) {
      return Failure(errorMessage: e.toString());
    } finally {
      await authLocalDataSource.deleteToken();
      apiService.updateToken(null);
    }
  }
}
