import 'package:dartz/dartz.dart';
import 'package:hall_manager/core/errors/schedule_failure.dart';
import 'package:hall_manager/features/schedule/domain/repos/schedule_repo.dart';

class GetLectureDatesUseCase {
  GetLectureDatesUseCase(this._repo);
  final ScheduleRepo _repo;

  Future<Either<ScheduleFailure, Set<DateTime>>> call({
    required String hallId,
    required DateTime from,
    required DateTime to,
  }) => _repo.getLectureDates(hallId: hallId, from: from, to: to);
}