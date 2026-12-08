import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:hall_manager/core/errors/auth_failure.dart';
import 'package:hall_manager/features/auth/data/data_sources/auth_remote_data_source.dart';
import 'package:hall_manager/features/auth/domain/entities/user_entity.dart';
import 'package:hall_manager/features/auth/domain/entities/user_role.dart';
import 'package:hall_manager/features/auth/domain/repos/auth_repo.dart';

class AuthRepoImpl implements AuthRepo {
  AuthRepoImpl(this._remote);

  final AuthRemoteDataSource _remote;

  @override
  Future<Either<AuthFailure, UserEntity>> login({
    required String email,
    required String password,
  }) {
    return _guard(() => _remote.login(email: email, password: password));
  }

  @override
  Future<Either<AuthFailure, UserEntity>> signUp({
    required String fullName,
    required String email,
    required String password,
    required UserRole role,
  }) {
    return _guard(
    () => _remote.signUp(
      fullName: fullName,
      email: email,
      password: password,
      role: role,
    ),
  );
  }

  @override
  Future<Either<AuthFailure, Unit>> sendPasswordReset(String email) =>
      _guard(() async {
        await _remote.sendPasswordReset(email);
        return unit;
      });

  @override
  Future<Either<AuthFailure, Unit>> logout() => _guard(() async {
    await _remote.logout();
    return unit;
  });

  @override
  Future<Either<AuthFailure, UserEntity?>> getCurrentUser() =>
      _guard(_remote.getCurrentUser);

  Future<Either<AuthFailure, T>> _guard<T>(Future<T> Function() action) async {
    try {
      return Right(await action());
    } on FirebaseAuthException catch (e) {
      return Left(AuthFailure.fromCode(e.code));
    } on FirebaseException catch (e) {
      return Left(
        e.code == 'unavailable'
            ? const AuthFailure(AuthErrorType.network)
            : const AuthFailure(AuthErrorType.unknown),
      );
    } on Object catch (e) {
      // _ProfileMissing وأي exception تاني
      return Left(
        e.runtimeType.toString() == '_ProfileMissing'
            ? const AuthFailure(AuthErrorType.profileMissing)
            : const AuthFailure(AuthErrorType.unknown),
      );
    }
  }
}