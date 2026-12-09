/// Domain entity representing an authenticated Malaeb player.
class AuthUser {
  const AuthUser({
    required this.id,
    required this.fullName,
    required this.phoneNumber,
  });

  final String id;
  final String fullName;
  final String phoneNumber;
}

/// Domain-level authentication failure types mapped to localized messages in UI.
enum AuthFailureReason { invalidCredentials, phoneAlreadyRegistered }

/// Domain exception thrown by authentication repositories.
class AuthException implements Exception {
  const AuthException(this.reason);

  final AuthFailureReason reason;
}
