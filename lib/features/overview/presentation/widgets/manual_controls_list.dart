import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hall_manager/core/theme/theme_x.dart';
import 'package:hall_manager/features/overview/presentation/controller/manual_controls_cubit/manual_controls_cubit.dart';
import 'package:hall_manager/features/overview/presentation/models/quick_control_item.dart';
import 'package:hall_manager/features/overview/presentation/widgets/manual_control_tile.dart';

class ManualControlsList extends StatelessWidget {
  const ManualControlsList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ManualControlsCubit, List<QuickControlItem>>(
      builder: (context, items) {
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: context.colors.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: context.colors.outline),
          ),
          child: Column(
            children: [
              for (var i = 0; i < items.length; i++) ...[
                if (i > 0) const SizedBox(height: 14),
                ManualControlTile(
                  item: items[i],
                  onToggle: () =>
                      context.read<ManualControlsCubit>().toggle(items[i].id),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}