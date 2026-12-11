import 'package:malaeb/core/result/result.dart';

import '../entities/auth_user_entity.dart';

abstract class AuthRepo {
  Future<Result<AuthUserEntity>> signIn({
    required String phoneNumber,
    required String password,
  });

  Future<Result<AuthUserEntity>> createAccount({
    required String fullName,
    required String phoneNumber,
    required String password,
  });

  Future<Result<void>> signOut();
}
