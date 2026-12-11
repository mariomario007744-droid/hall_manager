import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:hall_manager/core/errors/auth_failure.dart';
import 'package:hall_manager/core/utils/models/user_model.dart';
import 'package:hall_manager/features/splash/data/data_sources/splash_remote_data_source.dart';
import 'package:hall_manager/features/splash/data/repo/splash_repo.dart';

class SplashRepoImpl implements SplashRepo {
  SplashRepoImpl(this._remote);

  final SplashRemoteDataSource _remote;

  @override
  Future<Either<AuthFailure, UserModel?>> getCurrentUser() =>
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