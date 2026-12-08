import 'package:material_ui/material_ui.dart';
import 'package:hall_manager/core/theme/theme_x.dart';
import 'package:hall_manager/core/utils/text_style.dart';
import 'package:hall_manager/features/overview/presentation/models/quick_control_item.dart';

class ManualControlTile extends StatelessWidget {
  const ManualControlTile({
    super.key,
    required this.item,
    required this.onToggle,
  });

  final QuickControlItem item;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: context.colors.primaryContainer,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(item.icon, size: 18, color: context.colors.primary),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.title,
                style: Styles.fontSize14.copyWith(
                  fontWeight: FontWeight.w600,
                  color: context.colors.onSurface,
                ),
              ),
              Text(
                item.subtitle,
                style: Styles.fontSize10.copyWith(
                  color: context.extra.textHint,
                ),
              ),
            ],
          ),
        ),
        Switch(value: item.isOn, onChanged: (_) => onToggle()),
      ],
    );
  }
}