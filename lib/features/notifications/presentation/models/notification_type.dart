import 'package:flutter/material.dart';

enum NotificationType { lecture, device, temperature, motion, schedule }

extension NotificationTypeX on NotificationType {
  IconData get icon => switch (this) {
    NotificationType.lecture => Icons.calendar_today_outlined,
    NotificationType.device => Icons.co_present_outlined,
    NotificationType.temperature => Icons.thermostat_outlined,
    NotificationType.motion => Icons.monitor_heart_outlined,
    NotificationType.schedule => Icons.calendar_month_outlined,
  };
}