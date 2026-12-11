import 'package:dartz/dartz.dart';
import 'package:hall_manager/core/errors/notification_failure.dart';
import 'package:hall_manager/features/notifications/domain/entities/app_notification.dart';

abstract class NotificationRepo {
  Stream<Either<NotificationFailure, List<AppNotification>>> watchFeed();

  Stream<Either<NotificationFailure, Set<String>>> watchReadIds();

  Future<Either<NotificationFailure, Unit>> markRead(String id);

  Future<Either<NotificationFailure, Unit>> markAllRead(List<String> ids);
}