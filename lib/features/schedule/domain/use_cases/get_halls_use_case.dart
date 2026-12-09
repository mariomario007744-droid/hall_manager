import 'package:dartz/dartz.dart';
import 'package:hall_manager/core/errors/schedule_failure.dart';
import 'package:hall_manager/features/schedule/domain/entities/hall.dart';
import 'package:hall_manager/features/schedule/domain/repos/schedule_repo.dart';

class GetHallsUseCase {
  GetHallsUseCase(this._repo);
  final ScheduleRepo _repo;

  Future<Either<ScheduleFailure, List<Hall>>> call() => _repo.getHalls();
}