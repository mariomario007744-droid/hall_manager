
import 'package:hall_manager/features/notifications/presentation/models/notification_type.dart';

class AppNotification {
  final String id;
  final NotificationType type;
  final String title;
  final String subtitle;
  final String? hallId;
  final DateTime createdAt;

  const AppNotification({
    required this.id,
    required this.type,
    required this.title,
    required this.subtitle,
    required this.createdAt,
    this.hallId,
  });
}