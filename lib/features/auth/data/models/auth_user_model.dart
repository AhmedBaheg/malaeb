import '../../domain/entities/auth_user.dart';

/// Data model for serialization between auth data sources and [AuthUser].
class AuthUserModel {
  const AuthUserModel({
    required this.id,
    required this.fullName,
    required this.phoneNumber,
    required this.password,
  });

  final String id;
  final String fullName;
  final String phoneNumber;
  final String password;

  factory AuthUserModel.fromMap(Map<String, dynamic> map) {
    return AuthUserModel(
      id: map['id'] as String? ?? '',
      fullName: map['fullName'] as String? ?? '',
      phoneNumber: map['phoneNumber'] as String? ?? '',
      password: map['password'] as String? ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'fullName': fullName,
      'phoneNumber': phoneNumber,
      'password': password,
    };
  }

  AuthUser toEntity() {
    return AuthUser(id: id, fullName: fullName, phoneNumber: phoneNumber);
  }
}
