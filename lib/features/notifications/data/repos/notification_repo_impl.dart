import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:hall_manager/core/errors/notification_failure.dart';
import 'package:hall_manager/features/notifications/data/data_sources/notification_remote_data_source.dart';
import 'package:hall_manager/features/notifications/domain/entities/app_notification.dart';
import 'package:hall_manager/features/notifications/domain/repos/notification_repo.dart';

class NotificationRepoImpl implements NotificationRepo {
  NotificationRepoImpl(this._remote);

  final NotificationRemoteDataSource _remote;

  @override
  Stream<Either<NotificationFailure, List<AppNotification>>> watchFeed() =>
      _guardStream(_remote.watchFeed);

  @override
  Stream<Either<NotificationFailure, Set<String>>> watchReadIds() =>
      _guardStream(_remote.watchReadIds);

  @override
  Future<Either<NotificationFailure, Unit>> markRead(String id) =>
      _guard(() => _remote.markRead(id));

  @override
  Future<Either<NotificationFailure, Unit>> markAllRead(List<String> ids) =>
      _guard(() => _remote.markAllRead(ids));

  Stream<Either<NotificationFailure, T>> _guardStream<T>(
    Stream<T> Function() source,
  ) async* {
    try {
      await for (final data in source()) {
        yield Right(data);
      }
    } catch (e) {
      yield Left(_toFailure(e));
    }
  }

  Future<Either<NotificationFailure, Unit>> _guard(
    Future<void> Function() action,
  ) async {
    try {
      await action();
      return const Right(unit);
    } catch (e) {
      return Left(_toFailure(e));
    }
  }

  NotificationFailure _toFailure(Object error) => switch (error) {
    FirebaseException(:final code) => NotificationFailure.fromCode(code),
    _ => const NotificationFailure(NotificationErrorType.unknown),
  };
}