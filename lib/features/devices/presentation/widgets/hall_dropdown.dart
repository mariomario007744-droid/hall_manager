import 'package:flutter/material.dart';
import 'package:hall_manager/core/l10n/l10n_x.dart';
import 'package:hall_manager/core/theme/theme_x.dart';
import 'package:hall_manager/core/utils/text_style.dart';
import 'package:hall_manager/core/widgets/labeled_field.dart';

class HallDropdown extends StatelessWidget {
  const HallDropdown({super.key});

  static const List<String> _halls = ['Hall A-204', 'Hall A-205', 'Hall A-206', 'Hall A-207'];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        LabeledField(
          label: context.l10n.lectureHall,
        ),
        Container(
            padding: const EdgeInsetsDirectional.only(start: 14, end: 10),
            decoration: BoxDecoration(
              color: context.colors.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: context.colors.outline),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.meeting_room_outlined,
                  size: 20,
                  color: context.colors.primary,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: _halls.first,
                      isExpanded: true,
                      borderRadius: BorderRadius.circular(16),
                      dropdownColor: context.colors.surface,
                      icon: Icon(
                        Icons.keyboard_arrow_down,
                        color: context.extra.textHint,
                      ),
                      style: Styles.fontSize14.copyWith(
                        fontWeight: FontWeight.w600,
                        color: context.colors.onSurface,
                      ),
                      items: [
                        for (final hall in _halls)
                          DropdownMenuItem(value: hall, child: Text(hall)),
                      ],
                      onChanged: (_) {},
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}