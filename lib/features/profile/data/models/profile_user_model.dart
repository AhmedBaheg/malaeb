import '../../domain/entities/profile_user_entity.dart';

class ProfileUserModel {
  final String id;
  final String name;
  final String phone;

  const ProfileUserModel({
    required this.id,
    required this.name,
    required this.phone,
  });

  factory ProfileUserModel.fromJson(Map<String, dynamic> json) {
    return ProfileUserModel(
      id: json['id'] as String,
      name: json['name'] as String,
      phone: json['phone'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'phone': phone,
    };
  }

  ProfileUserEntity toEntity() {
    return ProfileUserEntity(
      id: id,
      name: name,
      phone: phone,
    );
  }
}
