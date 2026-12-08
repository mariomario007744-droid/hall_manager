import 'package:flutter/material.dart';
import 'package:hall_manager/core/theme/theme_x.dart';
import 'package:hall_manager/core/utils/text_style.dart';
import 'package:hall_manager/features/overview/presentation/models/level_device_state.dart';

class LevelSelector extends StatelessWidget {
  const LevelSelector({
    super.key,
    required this.level,
    required this.enabled,
    required this.onSelected,
  });

  final int level;
  final bool enabled;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: enabled ? 1 : 0.4,
      child: Row(
        children: [
          for (var i = 1; i <= LevelDeviceState.maxLevel; i++) ...[
            if (i > 1) const SizedBox(width: 8),
            Expanded(
              child: _LevelSegment(
                value: i,
                selected: i == level,
                onTap: enabled ? () => onSelected(i) : null,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _LevelSegment extends StatelessWidget {
  const _LevelSegment({
    required this.value,
    required this.selected,
    required this.onTap,
  });

  final int value;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        height: 40,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? context.colors.primary : context.colors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? context.colors.primary : context.colors.outline,
          ),
        ),
        child: Text(
          '$value',
          style: Styles.fontSize14.copyWith(
            fontWeight: FontWeight.w600,
            color: selected ? context.colors.onPrimary : context.extra.textHint,
          ),
        ),
      ),
    );
  }
}