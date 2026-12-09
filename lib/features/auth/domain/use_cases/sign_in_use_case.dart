import '../entities/auth_user.dart';
import '../repositories/auth_repository.dart';

/// Authenticates an existing player with phone number and password.
class SignInUseCase {
  const SignInUseCase(this._repository);

  final AuthRepository _repository;

  Future<AuthUser> call({
    required String phoneNumber,
    required String password,
  }) {
    return _repository.signIn(phoneNumber: phoneNumber, password: password);
  }
}
