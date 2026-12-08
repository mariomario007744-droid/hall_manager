// widgets/quick_control_card.dart
import 'package:material_ui/material_ui.dart';
import 'package:hall_manager/core/theme/theme_x.dart';
import 'package:hall_manager/core/utils/text_style.dart';
import 'package:hall_manager/features/overview/presentation/models/quick_control_item.dart';

class QuickControlCard extends StatelessWidget {
  const QuickControlCard({
    super.key,
    required this.item,
    required this.onToggle,
  });

  final QuickControlItem item;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final on = item.isOn;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: on ? context.colors.primaryContainer : context.colors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: on ? context.extra.primaryBorder : context.colors.outline,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: on ? context.colors.primary : context.extra.subtle,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  item.icon,
                  size: 20,
                  color: on ? Colors.white : context.extra.textHint,
                ),
              ),
              const Spacer(),
              Switch(value: on, onChanged: (_) => onToggle()),
            ],
          ),
          const Spacer(),
          Text(
            item.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Styles.fontSize14.copyWith(
              fontWeight: FontWeight.w600,
              color: context.colors.onSurface,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            item.subtitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Styles.fontSize10.copyWith(color: context.extra.textHint),
          ),
        ],
      ),
    );
  }
}