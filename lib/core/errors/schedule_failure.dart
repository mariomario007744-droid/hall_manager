// core/errors/schedule_failure.dart
enum ScheduleErrorType { network, permissionDenied, unknown }

class ScheduleFailure {
  final ScheduleErrorType type;

  const ScheduleFailure(this.type);

  factory ScheduleFailure.fromCode(String code) => switch (code) {
    'unavailable' || 'deadline-exceeded' =>
      const ScheduleFailure(ScheduleErrorType.network),
    'permission-denied' || 'unauthenticated' =>
      const ScheduleFailure(ScheduleErrorType.permissionDenied),
    _ => const ScheduleFailure(ScheduleErrorType.unknown),
  };
}