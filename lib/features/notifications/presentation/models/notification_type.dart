import 'package:flutter/material.dart';
import 'package:hall_manager/features/notifications/domain/entities/notification_type.dart';

extension NotificationTypeX on NotificationType {
  IconData get icon => switch (this) {
    NotificationType.lectureReminder ||
    NotificationType.lectureStarted => Icons.calendar_today_outlined,
    NotificationType.deviceAlert => Icons.co_present_outlined,
    NotificationType.temperatureAlert => Icons.thermostat_outlined,
    NotificationType.motionDetected => Icons.monitor_heart_outlined,
    NotificationType.scheduleUpdated => Icons.calendar_month_outlined,
    NotificationType.unknown => Icons.notifications_none_outlined,
  };
}