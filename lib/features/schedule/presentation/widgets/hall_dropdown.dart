import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hall_manager/core/l10n/l10n_x.dart';
import 'package:hall_manager/core/theme/theme_x.dart';
import 'package:hall_manager/core/utils/text_style.dart';
import 'package:hall_manager/core/widgets/labeled_field.dart';
import 'package:hall_manager/features/schedule/presentation/controller/selected_hall_cubit/selected_hall_cubit.dart';
import 'package:hall_manager/features/schedule/presentation/models/hall.dart';

class HallDropdown extends StatelessWidget {
  const HallDropdown({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        LabeledField(label: context.l10n.lectureHall),
        BlocBuilder<SelectedHallCubit, Hall>(
          builder: (context, selected) {
            return Container(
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
                      child: DropdownButton<Hall>(
                        value: selected,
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
                          for (final hall in Hall.mock)
                            DropdownMenuItem(
                              value: hall,
                              child: Text(hall.name),
                            ),
                        ],
                        onChanged: (hall) {
                          if (hall != null) {
                            context.read<SelectedHallCubit>().select(hall);
                          }
                        },
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}
