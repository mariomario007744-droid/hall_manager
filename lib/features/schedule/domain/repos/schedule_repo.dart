import 'package:dartz/dartz.dart';
import 'package:hall_manager/core/errors/schedule_failure.dart';
import 'package:hall_manager/features/schedule/domain/entities/hall.dart';
import 'package:hall_manager/features/schedule/domain/entities/lecture.dart';

abstract class ScheduleRepo {
  Future<Either<ScheduleFailure, List<Hall>>> getHalls();

  Future<Either<ScheduleFailure, List<Lecture>>> getLectures({
    required String hallId,
    required DateTime date,
  });

  Future<Either<ScheduleFailure, Set<DateTime>>> getLectureDates({
    required String hallId,
    required DateTime from,
    required DateTime to,
  });
}