import 'package:hall_manager/features/schedule/domain/entities/lecture.dart';

class LectureModel extends Lecture {
  const LectureModel({
    required super.id,
    required super.hallId,
    required super.title,
    required super.instructor,
    required super.start,
    required super.end,
    super.studentsCount,
  });

  factory LectureModel.fromMap(
    String id,
    String hallId,
    Map<String, dynamic> map,
  ) {
    final date = parseDateKey(map['date'] as String);
    return LectureModel(
      id: id,
      hallId: hallId,
      title: map['title'] as String? ?? '',
      instructor: map['instructor'] as String? ?? '',
      start: _withTime(date, map['startAt'] as String),
      end: _withTime(date, map['endAt'] as String),
      studentsCount: (map['studentsCount'] as num?)?.toInt(),
    );
  }

  static String dateKey(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-'
      '${d.month.toString().padLeft(2, '0')}-'
      '${d.day.toString().padLeft(2, '0')}';

  static DateTime parseDateKey(String key) {
    final p = key.split('-');
    return DateTime(int.parse(p[0]), int.parse(p[1]), int.parse(p[2]));
  }

  static DateTime _withTime(DateTime date, String hhmm) {
    final p = hhmm.split(':');
    return DateTime(
      date.year,
      date.month,
      date.day,
      int.parse(p[0]),
      int.parse(p[1]),
    );
  }
}