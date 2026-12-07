import 'package:hall_manager/features/auth/domain/entities/user_entity.dart';
import 'package:hall_manager/features/auth/domain/entities/user_role.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.uid,
    required super.fullName,
    required super.email,
    required super.role,
  });

  factory UserModel.fromMap(String uid, Map<String, dynamic> map) => UserModel(
    uid: uid,
    fullName: map['fullName'] as String? ?? '',
    email: map['email'] as String? ?? '',
    role: UserRole.fromName(map['role'] as String?),
  );

  Map<String, dynamic> toMap() => {
    'fullName': fullName,
    'email': email,
    'role': role.name,
  };
}