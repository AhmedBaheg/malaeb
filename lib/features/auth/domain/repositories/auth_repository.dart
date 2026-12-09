import '../entities/auth_user.dart';

/// Repository contract for player authentication operations.
abstract interface class AuthRepository {
  Future<AuthUser> signIn({
    required String phoneNumber,
    required String password,
  });

  Future<AuthUser> createAccount({
    required String fullName,
    required String phoneNumber,
    required String password,
  });
}
