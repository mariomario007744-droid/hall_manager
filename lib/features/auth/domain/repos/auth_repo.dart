import 'package:dartz/dartz.dart';
import 'package:hall_manager/core/errors/auth_failure.dart';
import 'package:hall_manager/features/auth/domain/entities/user_entity.dart';

abstract class AuthRepo {
  Future<Either<AuthFailure, UserEntity>> login({
    required String email,
    required String password,
  });
}