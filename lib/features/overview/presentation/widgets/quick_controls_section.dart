import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hall_manager/core/l10n/l10n_x.dart';
import 'package:hall_manager/features/overview/presentation/controller/quick_controls_cubit/quick_controls_cubit.dart';
import 'package:hall_manager/features/overview/presentation/models/quick_control_item.dart';
import 'package:hall_manager/features/overview/presentation/widgets/quick_control_card.dart';
import 'package:hall_manager/core/widgets/section_heading.dart';

class QuickControlsSection extends StatelessWidget {
  const QuickControlsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeading(
          title: context.l10n.quickControls,
          actionLabel: context.l10n.viewAll,
          onActionTap: () {
          },
        ),
        const SizedBox(height: 14),
        BlocBuilder<QuickControlsCubit, List<QuickControlItem>>(
          builder: (context, items) {
            return GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: items.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                mainAxisExtent: 130,
              ),
              itemBuilder: (context, i) => QuickControlCard(
                item: items[i],
                onToggle: () =>
                    context.read<QuickControlsCubit>().toggle(items[i].id),
              ),
            );
          },
        ),
      ],
    );
  }
}