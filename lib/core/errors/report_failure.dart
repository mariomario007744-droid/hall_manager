enum ReportErrorType { empty, network, unauthenticated, unknown }

class ReportFailure {
  final ReportErrorType type;

  const ReportFailure(this.type);

  factory ReportFailure.fromCode(String code) => switch (code) {
    'unavailable' || 'deadline-exceeded' =>
      const ReportFailure(ReportErrorType.network),
    'permission-denied' || 'unauthenticated' =>
      const ReportFailure(ReportErrorType.unauthenticated),
    _ => const ReportFailure(ReportErrorType.unknown),
  };
}