import 'package:hall_manager/features/schedule/domain/entities/lecture_status.dart';

class Lecture {
  final String id;
  final String hallId;
  final String title;
  final String instructor;
  final DateTime start;
  final DateTime end;
  final int? studentsCount;

  const Lecture({
    required this.id,
    required this.hallId,
    required this.title,
    required this.instructor,
    required this.start,
    required this.end,
    this.studentsCount,
  });

  LectureStatus statusAt(DateTime now) {
    if (now.isBefore(start)) return LectureStatus.upcoming;
    if (now.isBefore(end)) return LectureStatus.inProgress;
    return LectureStatus.completed;
  }
}