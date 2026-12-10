import 'package:hall_manager/core/errors/schedule_failure.dart';
import 'package:hall_manager/features/schedule/domain/entities/lecture.dart';

sealed class LecturesState {
  const LecturesState();
}

final class LecturesLoading extends LecturesState {
  const LecturesLoading();
}

final class LecturesLoaded extends LecturesState {
  const LecturesLoaded(this.lectures);

  final List<Lecture> lectures;
}

final class LecturesError extends LecturesState {
  const LecturesError(this.failure);

  final ScheduleFailure failure;
}