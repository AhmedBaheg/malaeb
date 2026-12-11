import 'package:injectable/injectable.dart';
import 'package:malaeb/core/result/result.dart';
import 'package:malaeb/features/auth/domain/entities/auth_user_entity.dart';
import 'package:malaeb/features/auth/domain/repo/auth_repo.dart';

@lazySingleton
class CreateAccountUseCase {
  final AuthRepo _authRepo;

  CreateAccountUseCase({required this._authRepo});

  Future<Result<AuthUserEntity>> call({
    required String fullName,
    required String phoneNumber,
    required String password,
  }) {
    return _authRepo.createAccount(
      fullName: fullName,
      phoneNumber: phoneNumber,
      password: password,
    );
  }
}
