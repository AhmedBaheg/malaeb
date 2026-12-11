import '../../models/auth_user_model.dart';

/// Remote data source contract reserved for future backend API integration.
abstract interface class AuthRemoteDataSource {
  Future<AuthUserModel> signIn({
    required String phoneNumber,
    required String password,
  });

  Future<AuthUserModel> createAccount({
    required String fullName,
    required String phoneNumber,
    required String password,
  });

  Future<void> signOut();
}
