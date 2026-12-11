/// Domain entity representing an authenticated Malaeb player.
class AuthUserEntity {
  const AuthUserEntity({
    required this.id,
    required this.fullName,
    required this.phoneNumber,
  });

  final String id;
  final String fullName;
  final String phoneNumber;
}
