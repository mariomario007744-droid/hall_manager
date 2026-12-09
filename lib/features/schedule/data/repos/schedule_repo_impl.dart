import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:hall_manager/core/errors/schedule_failure.dart';
import 'package:hall_manager/features/schedule/data/data_sources/schedule_remote_data_source.dart';
import 'package:hall_manager/features/schedule/domain/entities/hall.dart';
import 'package:hall_manager/features/schedule/domain/entities/lecture.dart';
import 'package:hall_manager/features/schedule/domain/repos/schedule_repo.dart';

class ScheduleRepoImpl implements ScheduleRepo {
  ScheduleRepoImpl(this._remote);

  final ScheduleRemoteDataSource _remote;

  @override
  Future<Either<ScheduleFailure, List<Hall>>> getHalls() =>
      _guard(_remote.getHalls);

  @override
  Future<Either<ScheduleFailure, List<Lecture>>> getLectures({
    required String hallId,
    required DateTime date,
  }) => _guard(() => _remote.getLectures(hallId: hallId, date: date));

  @override
  Future<Either<ScheduleFailure, Set<DateTime>>> getLectureDates({
    required String hallId,
    required DateTime from,
    required DateTime to,
  }) => _guard(
    () => _remote.getLectureDates(hallId: hallId, from: from, to: to),
  );

  Future<Either<ScheduleFailure, T>> _guard<T>(
    Future<T> Function() action,
  ) async {
    try {
      return Right(await action());
    } on FirebaseException catch (e) {
      return Left(ScheduleFailure.fromCode(e.code));
    } on Object {
      return const Left(ScheduleFailure(ScheduleErrorType.unknown));
    }
  }
}