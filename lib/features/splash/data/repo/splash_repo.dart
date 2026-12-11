import 'package:dartz/dartz.dart';
import 'package:hall_manager/core/errors/auth_failure.dart';
import 'package:hall_manager/core/utils/models/user_model.dart';

abstract class SplashRepo {
  Future<Either<AuthFailure, UserModel?>> getCurrentUser();
}