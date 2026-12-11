import 'package:dartz/dartz.dart';
import 'package:hall_manager/core/errors/notification_failure.dart';
import 'package:hall_manager/features/notifications/domain/entities/app_notification.dart';
import 'package:hall_manager/features/notifications/domain/repos/notification_repo.dart';

class WatchNotificationsUseCase {
  WatchNotificationsUseCase(this._repo);
  final NotificationRepo _repo;

  Stream<Either<NotificationFailure, List<AppNotification>>> call() =>
      _repo.watchFeed();
}

class WatchReadNotificationIdsUseCase {
  WatchReadNotificationIdsUseCase(this._repo);
  final NotificationRepo _repo;

  Stream<Either<NotificationFailure, Set<String>>> call() =>
      _repo.watchReadIds();
}

class MarkNotificationReadUseCase {
  MarkNotificationReadUseCase(this._repo);
  final NotificationRepo _repo;

  Future<Either<NotificationFailure, Unit>> call(String id) =>
      _repo.markRead(id);
}

class MarkAllNotificationsReadUseCase {
  MarkAllNotificationsReadUseCase(this._repo);
  final NotificationRepo _repo;

  Future<Either<NotificationFailure, Unit>> call(List<String> ids) =>
      _repo.markAllRead(ids);
}