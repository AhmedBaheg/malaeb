import '../../domain/entities/auth_user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../data_sources/local/mock_auth_local_data_source.dart';

/// Repository implementation using [AuthLocalDataSource] (currently mock).
class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl(this._localDataSource);

  final AuthLocalDataSource _localDataSource;

  @override
  Future<AuthUser> signIn({
    required String phoneNumber,
    required String password,
  }) async {
    final model = await _localDataSource.signIn(
      phoneNumber: phoneNumber,
      password: password,
    );
    return model.toEntity();
  }

  @override
  Future<AuthUser> createAccount({
    required String fullName,
    required String phoneNumber,
    required String password,
  }) async {
    final model = await _localDataSource.createAccount(
      fullName: fullName,
      phoneNumber: phoneNumber,
      password: password,
    );
    return model.toEntity();
  }
}
