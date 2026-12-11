enum NotificationErrorType { network, permissionDenied, unknown }

class NotificationFailure {
  final NotificationErrorType type;

  const NotificationFailure(this.type);

  factory NotificationFailure.fromCode(String code) => switch (code) {
    'unavailable' || 'deadline-exceeded' =>
      const NotificationFailure(NotificationErrorType.network),
    'permission-denied' || 'unauthenticated' =>
      const NotificationFailure(NotificationErrorType.permissionDenied),
    _ => const NotificationFailure(NotificationErrorType.unknown),
  };
}