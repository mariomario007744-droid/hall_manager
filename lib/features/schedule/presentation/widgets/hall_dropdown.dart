import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hall_manager/core/l10n/l10n_x.dart';
import 'package:hall_manager/core/theme/theme_x.dart';
import 'package:hall_manager/core/utils/text_style.dart';
import 'package:hall_manager/core/widgets/labeled_field.dart';
import 'package:hall_manager/features/schedule/domain/entities/hall.dart';
import 'package:hall_manager/features/schedule/presentation/controller/hall_selection_cubit/hall_selection_cubit.dart';
import 'package:hall_manager/features/schedule/presentation/controller/hall_selection_cubit/hall_selection_state.dart';
import 'package:hall_manager/features/schedule/presentation/widgets/schedule_error_view.dart';

class HallDropdown extends StatelessWidget {
  const HallDropdown({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        LabeledField(
          label: context.l10n.lectureHall,
        ),
        BlocBuilder<HallSelectionCubit, HallSelectionState>(
            builder: (context, state) => switch (state) {
              HallSelectionLoading() => const _HallShell(
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                ),
              ),
              HallSelectionError(:final failure) => _HallShell(
                child: ScheduleErrorView(
                  failure: failure,
                  onRetry: () => context.read<HallSelectionCubit>().load(),
                ),
              ),
              HallSelectionLoaded(:final halls, :final selected) => _HallShell(
                child: halls.isEmpty
                    ? Text(
                        context.l10n.noHalls,
                        style: Styles.fontSize12.copyWith(
                          fontWeight: FontWeight.w400,
                          color: context.extra.textHint,
                        ),
                      )
                    : DropdownButtonHideUnderline(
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
                            for (final hall in halls)
                              DropdownMenuItem(value: hall, child: Text(hall.name)),
                          ],
                          onChanged: (hall) {
                            if (hall != null) {
                              context.read<HallSelectionCubit>().select(hall);
                            }
                          },
                        ),

                      ),
              ),
            },
          ),
      ],
    );
  }
}

class _HallShell extends StatelessWidget {
  const _HallShell({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 52),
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
          Expanded(child: child),
        ],
      ),
    );
  }
}
