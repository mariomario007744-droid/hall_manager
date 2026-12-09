import 'package:hall_manager/core/errors/schedule_failure.dart';
import 'package:hall_manager/features/schedule/domain/entities/hall.dart';

sealed class HallSelectionState {
  const HallSelectionState();
}

final class HallSelectionLoading extends HallSelectionState {
  const HallSelectionLoading();
}

final class HallSelectionLoaded extends HallSelectionState {
  const HallSelectionLoaded({required this.halls, required this.selected});

  final List<Hall> halls;
  final Hall? selected;
}

final class HallSelectionError extends HallSelectionState {
  const HallSelectionError(this.failure);

  final ScheduleFailure failure;
}