import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:hall_manager/core/errors/report_failure.dart';
import 'package:hall_manager/features/settings/data/data_sources/report_remote_data_source.dart';
import 'package:hall_manager/features/settings/domain/repos/report_repo.dart';

class ReportRepoImpl implements ReportRepo {
  ReportRepoImpl(this._remote);

  final ReportRemoteDataSource _remote;

  @override
  Future<Either<ReportFailure, Unit>> submit(String message) async {
    try {
      await _remote.submit(message);
      return const Right(unit);
    } on FirebaseAuthException catch (e) {
      return Left(ReportFailure.fromCode(e.code));
    } on FirebaseException catch (e) {
      return Left(ReportFailure.fromCode(e.code));
    } catch (_) {
      return const Left(ReportFailure(ReportErrorType.unknown));
    }
  }
}