import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hall_manager/features/notifications/domain/entities/app_notification.dart';
import 'package:hall_manager/features/notifications/domain/use_cases/notification_use_cases.dart';
import 'package:hall_manager/features/notifications/presentation/models/notification_item.dart';
import 'package:intl/intl.dart';

class NotificationFeedCubit extends Cubit<List<NotificationItem>> {
  NotificationFeedCubit({
    required WatchNotificationsUseCase watchFeed,
    required WatchReadNotificationIdsUseCase watchReads,
    required MarkNotificationReadUseCase setRead,
    required MarkAllNotificationsReadUseCase setAllRead,
  }) : _setRead = setRead,
       _setAllRead = setAllRead,
       super(const []) {
    _feedSub = watchFeed().listen(
      (result) => result.fold((_) {}, (feed) {
        _feed = feed;
        _sync();
      }),
    );
    _readsSub = watchReads().listen(
      (result) => result.fold((_) {}, (ids) {
        _readIds = ids;
        _sync();
      }),
    );
  }

  final MarkNotificationReadUseCase _setRead;
  final MarkAllNotificationsReadUseCase _setAllRead;
  late final StreamSubscription<dynamic> _feedSub;
  late final StreamSubscription<dynamic> _readsSub;

  List<AppNotification> _feed = const [];
  Set<String> _readIds = const {};

  void _sync() {
    if (isClosed) return;
    final timeFmt = DateFormat('HH:mm');
    emit([
      for (final n in _feed)
        NotificationItem(
          id: n.id,
          type: n.type,
          title: n.title,
          subtitle: n.subtitle,
          time: timeFmt.format(n.createdAt),
          isRead: _readIds.contains(n.id),
        ),
    ]);
  }

  /// optimistic: بنحدّث الـ UI فوراً، والـ stream بيأكد بعدين
  void markRead(String id) {
    _readIds = {..._readIds, id};
    _sync();
    _setRead(id);
  }

  void markAllRead() {
    final unread = state.where((i) => !i.isRead).map((i) => i.id).toList();
    if (unread.isEmpty) return;
    _readIds = {..._readIds, ...unread};
    _sync();
    _setAllRead(unread);
  }

  @override
  Future<void> close() async {
    await _feedSub.cancel();
    await _readsSub.cancel();
    return super.close();
  }
}