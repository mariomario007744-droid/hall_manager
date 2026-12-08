// models/lecture.dart
import 'package:material_ui/material_ui.dart';
import 'package:hall_manager/features/schedule/presentation/models/lecture_status.dart';

class Lecture {
  final String id;
  final String title;
  final String instructor;
  final String hallName;
  final int? studentsCount; // null لو لسه مفيش طلاب (محاضرة جديدة)
  final TimeOfDay start;
  final TimeOfDay end;
  final LectureStatus status;

  const Lecture({
    required this.id,
    required this.title,
    required this.instructor,
    required this.hallName,
    required this.start,
    required this.end,
    required this.status,
    this.studentsCount,
  });

  static String _fmt(TimeOfDay t) =>
      '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';

  String get startLabel => _fmt(start);

  String get timeRange => '${_fmt(start)} – ${_fmt(end)}';
}