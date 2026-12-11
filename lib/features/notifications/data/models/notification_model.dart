import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hall_manager/features/notifications/domain/entities/app_notification.dart';
import 'package:hall_manager/features/notifications/domain/entities/notification_type.dart';

class NotificationModel extends AppNotification {
  const NotificationModel({
    required super.id,
    required super.type,
    required super.title,
    required super.subtitle,
    required super.createdAt,
    super.hallId,
  });

  factory NotificationModel.fromMap(String id, Map<String, dynamic> map) =>
      NotificationModel(
        id: id,
        type: NotificationType.fromName(map['type'] as String?),
        title: map['title'] as String? ?? '',
        subtitle: map['subtitle'] as String? ?? '',
        hallId: map['hallId'] as String?,
        // الـ serverTimestamp بيكون null لحد ما الـ server يرد
        createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      );
}