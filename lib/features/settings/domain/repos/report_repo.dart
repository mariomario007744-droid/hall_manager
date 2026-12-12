import 'package:dartz/dartz.dart';
import 'package:hall_manager/core/errors/report_failure.dart';

abstract class ReportRepo {
  Future<Either<ReportFailure, Unit>> submit(String message);
}