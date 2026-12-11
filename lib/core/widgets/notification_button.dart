import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hall_manager/core/theme/theme_x.dart';
import 'package:hall_manager/core/utils/app_router/app_route_names.dart';
import 'package:hall_manager/features/notifications/presentation/controller/notification_feed_cubit/notification_feed_cubit.dart';
import 'package:hall_manager/features/notifications/presentation/models/notification_item.dart';

class NotificationButton extends StatelessWidget {
  const NotificationButton({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NotificationFeedCubit, List<NotificationItem>>(
      builder: (context, items) {
        final hasUnread = items.any((item) => !item.isRead);

        return InkWell(
          onTap: () => context.pushNamed(AppRouteNames.notifications),
          customBorder: const CircleBorder(),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: context.colors.surface,
                  shape: BoxShape.circle,
                  border: Border.all(color: context.colors.outline),
                ),
                child: Icon(
                  Icons.bolt,
                  color: context.colors.primary,
                  size: 22,
                ),
              ),
              if (hasUnread)
                PositionedDirectional(
                  top: 0,
                  end: 0,
                  child: Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: context.colors.error,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
