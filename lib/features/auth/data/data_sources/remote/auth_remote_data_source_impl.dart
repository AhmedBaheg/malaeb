import 'package:injectable/injectable.dart';
import 'package:malaeb/core/services/api_service.dart';
import 'package:malaeb/core/utils/endpoints.dart';
import 'package:malaeb/features/auth/data/data_sources/remote/auth_remote_data_source.dart';
import 'package:malaeb/features/auth/data/models/auth_user_model.dart';

@LazySingleton(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiService _apiService;

  AuthRemoteDataSourceImpl({required this._apiService});

  @override
  Future<AuthUserModel> createAccount({
    required String fullName,
    required String phoneNumber,
    required String password,
  }) async {
    final response = await _apiService.post(
      Endpoints.registerEndpoint,
      data: {
        'name': fullName,
        'phone': phoneNumber,
        'password': password,
      },
    );
    return AuthUserModel.fromJson(response.data);
  }

  @override
  Future<AuthUserModel> signIn({
    required String phoneNumber,
    required String password,
  }) async {
    final response = await _apiService.post(
      Endpoints.loginEndpoint,
      data: {'phone': phoneNumber, 'password': password},
    );
    return AuthUserModel.fromJson(response.data);
  }

  @override
  Future<void> signOut() async {
    await _apiService.post(Endpoints.logoutEndpoint);
  }
}
