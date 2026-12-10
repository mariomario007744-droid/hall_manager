import 'package:flutter/material.dart';
import 'package:hall_manager/core/l10n/l10n_x.dart';
import 'package:hall_manager/core/theme/theme_x.dart';
import 'package:hall_manager/core/utils/text_style.dart';
import 'package:hall_manager/features/overview/domain/entities/device_levels.dart';
import 'package:hall_manager/features/overview/presentation/widgets/level_selector.dart';

class LevelControlCard extends StatelessWidget {
  const LevelControlCard({
    super.key,
    required this.icon,
    required this.title,
    required this.level,
    required this.onToggle,
    required this.onLevelChanged,
  });

  final IconData icon;
  final String title;
  final int level;
  final VoidCallback onToggle;
  final ValueChanged<int> onLevelChanged;

  @override
  Widget build(BuildContext context) {
    final on = level > DeviceLevels.off;

    return Container(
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
                  icon,
                  size: 20,
                  color: on ? Colors.white : context.extra.textHint,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: Styles.fontSize14.copyWith(
                    fontWeight: FontWeight.w600,
                    color: context.colors.onSurface,
                  ),
                ),
              ),
              Switch(value: on, onChanged: (_) => onToggle()),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            on ? context.l10n.levelLabel(level) : context.l10n.off,
            style: Styles.fontSize12.copyWith(
              fontWeight: FontWeight.w500,
              color: on ? context.colors.primary : context.extra.textHint,
            ),
          ),
          const SizedBox(height: 8),
          LevelSelector(level: level, onSelected: onLevelChanged),
        ],
      ),
    );
  }
}