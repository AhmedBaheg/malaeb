import 'package:injectable/injectable.dart';
import 'package:malaeb/core/result/result.dart';
import 'package:malaeb/features/auth/domain/entities/auth_user_entity.dart';
import 'package:malaeb/features/auth/domain/repo/auth_repo.dart';

@lazySingleton
class SignInUseCase {
  final AuthRepo _authRepo;

  SignInUseCase({required this._authRepo});

  Future<Result<AuthUserEntity>> call({
    required String phoneNumber,
    required String password,
  }) {
    return _authRepo.signIn(phoneNumber: phoneNumber, password: password);
  }
}
