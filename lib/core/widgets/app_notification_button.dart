import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hall_manager/core/theme/app_colors.dart';
import 'package:hall_manager/core/utils/app_router/app_route_names.dart';

class AppNotificationButton extends StatelessWidget {
  const AppNotificationButton({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        InkWell(
          onTap: onTap ?? () => context.pushNamed(AppRouteNames.notifications),
          borderRadius: BorderRadius.circular(22),
          child: Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
              border: Border.all(color: AppColors.border, width: 1),
            ),
            child: const Center(
              child: Icon(
                Icons.bolt_rounded,
                color: AppColors.primary,
                size: 22,
              ),
            ),
          ),
        ),
        Positioned(
          top: 2,
          right: 2,
          child: Container(
            width: 9,
            height: 9,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFFFF4D4D),
              border: Border.all(color: Colors.white, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }
}
