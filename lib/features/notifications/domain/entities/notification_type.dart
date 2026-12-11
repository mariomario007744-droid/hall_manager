enum NotificationType {
  lectureReminder,
  lectureStarted,
  deviceAlert,
  temperatureAlert,
  motionDetected,
  scheduleUpdated,
  unknown;

  static NotificationType fromName(String? name) =>
      NotificationType.values.firstWhere(
        (t) => t.name == name,
        orElse: () => NotificationType.unknown,
      );
}