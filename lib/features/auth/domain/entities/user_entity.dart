import 'package:hall_manager/features/auth/domain/entities/user_role.dart';

class UserEntity {
  final String uid;
  final String fullName;
  final String email;
  final UserRole role;

  const UserEntity({
    required this.uid,
    required this.fullName,
    required this.email,
    required this.role,
  });
}