import '../entities/auth_user.dart';
import '../repositories/auth_repository.dart';

/// Registers a new player account and returns the authenticated user.
class CreateAccountUseCase {
  const CreateAccountUseCase(this._repository);

  final AuthRepository _repository;

  Future<AuthUser> call({
    required String fullName,
    required String phoneNumber,
    required String password,
  }) {
    return _repository.createAccount(
      fullName: fullName,
      phoneNumber: phoneNumber,
      password: password,
    );
  }
}
