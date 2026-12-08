import 'package:material_ui/material_ui.dart';
import 'package:hall_manager/core/theme/theme_x.dart';
import 'package:hall_manager/core/utils/text_style.dart';
import 'package:intl/intl.dart';

class DayChip extends StatelessWidget {
  const DayChip({
    super.key,
    required this.date,
    required this.selected,
    required this.hasLectures,
    required this.onTap,
  });

  final DateTime date;
  final bool selected;
  final bool hasLectures;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toString();
    final textColor = selected ? Colors.white : context.colors.onSurface;
    final mutedColor = selected ? Colors.white70 : context.extra.textHint;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: selected ? context.colors.primary : context.colors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? context.colors.primary : context.colors.outline,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                DateFormat.E(locale).format(date),
                style: Styles.fontSize10.copyWith(color: mutedColor),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '${date.day}',
              style: Styles.fontSize14.copyWith(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: textColor,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              width: 5,
              height: 5,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: !hasLectures
                    ? Colors.transparent
                    : (selected ? Colors.white : context.colors.primary),
              ),
            ),
          ],
        ),
      ),
    );
  }
}