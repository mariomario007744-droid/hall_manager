import 'package:material_ui/material_ui.dart';
import 'package:hall_manager/core/theme/theme_x.dart';
import 'package:hall_manager/core/utils/text_style.dart';

class SectionHeading extends StatelessWidget {
  const SectionHeading({
    super.key,
    required this.title,
    required this.actionLabel,
    this.actionColor,
    this.onActionTap,
  });

  final String title;
  final String actionLabel;
  final Color? actionColor;
  final VoidCallback? onActionTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: Styles.fontSize14.copyWith(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: context.colors.onSurface,
            ),
          ),
        ),
        GestureDetector(
          onTap: onActionTap,
          child: Text(
            actionLabel,
            style: Styles.fontSize12.copyWith(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: actionColor ?? context.colors.primary,
            ),
          ),
        ),
      ],
    );
  }
}