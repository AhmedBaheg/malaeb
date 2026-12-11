import 'package:malaeb/features/auth/domain/entities/auth_user_entity.dart';

class AuthUserModel {
  final String token;
  final String id;
  final String name;
  final String phone;

  const AuthUserModel({
    required this.token,
    required this.id,
    required this.name,
    required this.phone,
  });

  factory AuthUserModel.fromJson(Map<String, dynamic> json) {
    final user = json['user'] as Map<String, dynamic>;

    return AuthUserModel(
      token: json['token'] as String,
      id: user['id'] as String,
      name: user['name'] as String,
      phone: user['phone'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'token': token,
      'user': {'id': id, 'name': name, 'phone': phone},
    };
  }

  factory AuthUserModel.fromEntity(AuthUserEntity entity) {
    return AuthUserModel(
      token: '',
      id: entity.id,
      name: entity.fullName,
      phone: entity.phoneNumber,
    );
  }

  AuthUserEntity toEntity() {
    return AuthUserEntity(id: id, fullName: name, phoneNumber: phone);
  }
}
