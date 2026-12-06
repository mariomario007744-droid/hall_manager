// widgets/notification_button.dart
import 'package:flutter/material.dart';
import 'package:hall_manager/core/theme/theme_x.dart';

class NotificationButton extends StatelessWidget {
  const NotificationButton({super.key, this.hasUnread = true, this.onTap});

  final bool hasUnread;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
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
            child: Icon(Icons.bolt, color: context.colors.primary, size: 22),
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
  }
}