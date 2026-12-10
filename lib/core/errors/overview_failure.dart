enum OverviewErrorType { network, permissionDenied, invalidData, unknown }

class OverviewFailure {
  final OverviewErrorType type;

  const OverviewFailure(this.type);

  factory OverviewFailure.fromCode(String code) => switch (code) {
    'network-error' || 'disconnected' || 'unavailable' =>
      const OverviewFailure(OverviewErrorType.network),
    'permission-denied' =>
      const OverviewFailure(OverviewErrorType.permissionDenied),
    _ => const OverviewFailure(OverviewErrorType.unknown),
  };
}