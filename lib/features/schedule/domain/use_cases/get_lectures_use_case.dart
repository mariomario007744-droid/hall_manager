import 'package:dartz/dartz.dart';
import 'package:hall_manager/core/errors/schedule_failure.dart';
import 'package:hall_manager/features/schedule/domain/entities/lecture.dart';
import 'package:hall_manager/features/schedule/domain/repos/schedule_repo.dart';

class GetLecturesUseCase {
  GetLecturesUseCase(this._repo);
  final ScheduleRepo _repo;

  Future<Either<ScheduleFailure, List<Lecture>>> call({
    required String hallId,
    required DateTime date,
  }) => _repo.getLectures(hallId: hallId, date: date);
}