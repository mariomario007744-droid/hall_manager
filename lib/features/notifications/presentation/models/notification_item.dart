import 'package:hall_manager/features/notifications/presentation/models/notification_type.dart';

class NotificationItem {
  final String id;
  final NotificationType type;
  final String title;
  final String subtitle;
  final String time;
  final bool isRead;

  const NotificationItem({
    required this.id,
    required this.type,
    required this.title,
    required this.subtitle,
    required this.time,
    required this.isRead,
  });

  NotificationItem copyWith({bool? isRead}) => NotificationItem(
    id: id,
    type: type,
    title: title,
    subtitle: subtitle,
    time: time,
    isRead: isRead ?? this.isRead,
  );
}