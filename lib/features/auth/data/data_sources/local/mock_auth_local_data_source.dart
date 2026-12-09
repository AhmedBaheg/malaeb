import '../../../domain/entities/auth_user.dart';
import '../../models/auth_user_model.dart';

/// Local data source contract for authentication persistence.
abstract interface class AuthLocalDataSource {
  Future<AuthUserModel> signIn({
    required String phoneNumber,
    required String password,
  });

  Future<AuthUserModel> createAccount({
    required String fullName,
    required String phoneNumber,
    required String password,
  });
}

/// Mock local data source for testing Sign In and Create Account without an API.
class MockAuthLocalDataSource implements AuthLocalDataSource {
  final Map<String, AuthUserModel> _usersByPhone = {
    '01015774093': const AuthUserModel(
      id: 'mock_user_1',
      fullName: 'Ahmed Baheg',
      phoneNumber: '01015774093',
      password: '123456789',
    ),
  };

  String _normalizePhone(String phone) => phone.replaceAll(RegExp(r'\s+'), '');

  @override
  Future<AuthUserModel> signIn({
    required String phoneNumber,
    required String password,
  }) async {
    final normalized = _normalizePhone(phoneNumber);
    final user = _usersByPhone[normalized];
    if (user == null || user.password != password) {
      throw const AuthException(AuthFailureReason.invalidCredentials);
    }
    return user;
  }

  @override
  Future<AuthUserModel> createAccount({
    required String fullName,
    required String phoneNumber,
    required String password,
  }) async {
    final normalized = _normalizePhone(phoneNumber);
    if (_usersByPhone.containsKey(normalized)) {
      throw const AuthException(AuthFailureReason.phoneAlreadyRegistered);
    }
    final user = AuthUserModel(
      id: 'mock_user_${_usersByPhone.length + 1}',
      fullName: fullName.trim(),
      phoneNumber: normalized,
      password: password,
    );
    _usersByPhone[normalized] = user;
    return user;
  }
}
