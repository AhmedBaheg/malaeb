import 'package:injectable/injectable.dart';
import 'package:malaeb/core/result/result.dart';
import 'package:malaeb/features/auth/domain/repo/auth_repo.dart';

@lazySingleton
class SignOutUseCase {
  final AuthRepo _authRepo;

  SignOutUseCase({required this._authRepo});

  Future<Result<void>> call() {
    return _authRepo.signOut();
  }
}
