import 'package:flutter/material.dart';
import 'package:hall_manager/core/theme/theme_x.dart';
import 'package:hall_manager/core/utils/text_style.dart';

class ProfileCard extends StatelessWidget {
  const ProfileCard({
    super.key,
    required this.email,
    required this.roleLabel,
    this.onTap,
  });

  final String email;
  final String roleLabel;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            email,
            style: Styles.fontSize14.copyWith(
              fontWeight: FontWeight.w600,
              color: context.colors.onSurface,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            roleLabel,
            style: Styles.fontSize12.copyWith(
              fontWeight: FontWeight.w400,
              color: context.extra.textHint,
            ),
          ),
        ],
      ),
    );
  }
}
