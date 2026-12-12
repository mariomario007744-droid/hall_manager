import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hall_manager/core/l10n/l10n_x.dart';
import 'package:hall_manager/core/theme/theme_x.dart';
import 'package:hall_manager/core/utils/text_style.dart';
import 'package:hall_manager/core/widgets/section_heading.dart';
import 'package:hall_manager/features/notifications/presentation/controller/notification_feed_cubit/notification_feed_cubit.dart';
import 'package:hall_manager/features/notifications/presentation/models/notification_item.dart';
import 'package:hall_manager/features/notifications/presentation/widgets/all_read_banner.dart';
import 'package:hall_manager/features/notifications/presentation/widgets/notification_card.dart';

class NotificationsView extends StatelessWidget {
  const NotificationsView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: context.colors.surface,
      body: SafeArea(
        child: BlocBuilder<NotificationFeedCubit, List<NotificationItem>>(
          builder: (context, items) {
            final allRead = items.every((item) => item.isRead);
            final cubit = context.read<NotificationFeedCubit>();

            return SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      IconButton(
                        icon: Icon(
                          Icons.arrow_back,
                        ),
                        onPressed: () => context.pop(),
                      ),
                      Expanded(
                        child: SectionHeading(
                          title: l10n.notifications, actionLabel: '',
                          ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          l10n.today,
                          style: Styles.fontSize14.copyWith(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: context.colors.onSurface,
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: allRead ? null : cubit.markAllRead,
                        child: Text(
                          allRead ? l10n.allCaughtUp : l10n.markAllRead,
                          style: Styles.fontSize12.copyWith(
                            fontWeight: FontWeight.w600,
                            color: allRead
                                ? context.extra.successAccent
                                : context.colors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  if (allRead) ...[
                    const AllReadBanner(),
                    const SizedBox(height: 14),
                  ],
                  for (final item in items) ...[
                    NotificationCard(
                      item: item,
                      onTap: () => cubit.markRead(item.id),
                    ),
                    const SizedBox(height: 12),
                  ],
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}