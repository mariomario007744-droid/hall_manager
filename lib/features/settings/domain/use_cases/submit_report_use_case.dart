import 'package:dartz/dartz.dart';
import 'package:hall_manager/core/errors/report_failure.dart';
import 'package:hall_manager/features/settings/domain/repos/report_repo.dart';

class SubmitReportUseCase {
  SubmitReportUseCase(this._repo);
  final ReportRepo _repo;

  Future<Either<ReportFailure, Unit>> call(String message) {
    final trimmed = message.trim();
    if (trimmed.isEmpty) {
      return Future.value(const Left(ReportFailure(ReportErrorType.empty)));
    }
    return _repo.submit(trimmed);
  }
}