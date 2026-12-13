import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hall_manager/features/notifications/presentation/models/notification_item.dart';
import 'package:hall_manager/features/notifications/presentation/models/notification_type.dart';

class NotificationFeedCubit extends Cubit<List<NotificationItem>> {
  NotificationFeedCubit() : super(_mock);

  static const List<NotificationItem> _mock = [
    NotificationItem(
      id: '1',
      type: NotificationType.lecture,
      title: 'Lecture starts in 30 minutes',
      subtitle: 'Computer Networks · Hall A–204',
      time: '13:30',
      isRead: false,
    ),
    NotificationItem(
      id: '2',
      type: NotificationType.device,
      title: 'Projector disconnected',
      subtitle: 'Check the connection in Hall A–204.',
      time: '12:48',
      isRead: false,
    ),
    NotificationItem(
      id: '3',
      type: NotificationType.temperature,
      title: 'Temperature above 26°C',
      subtitle: 'Hall A–204 reached 27.2°C.',
      time: '12:20',
      isRead: false,
    ),
    NotificationItem(
      id: '4',
      type: NotificationType.motion,
      title: 'Motion detected',
      subtitle: 'Activity detected in Hall B–101.',
      time: '11:58',
      isRead: true,
    ),
    NotificationItem(
      id: '5',
      type: NotificationType.schedule,
      title: 'Schedule updated',
      subtitle: 'Computer Networks Lab was added.',
      time: '11:40',
      isRead: true,
    ),
  ];

  void markRead(String id) => emit([
    for (final item in state)
      if (item.id == id) item.copyWith(isRead: true) else item,
  ]);

  void markAllRead() => emit([
    for (final item in state) item.copyWith(isRead: true),
  ]);
}