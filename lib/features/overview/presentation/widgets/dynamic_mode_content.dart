import 'package:material_ui/material_ui.dart';
import 'package:hall_manager/core/l10n/l10n_x.dart';
import 'package:hall_manager/core/widgets/info_note.dart';
import 'package:hall_manager/core/widgets/section_heading.dart';
import 'package:hall_manager/features/overview/presentation/controller/lights_cubit/lights_cubit.dart';
import 'package:hall_manager/features/overview/presentation/controller/ventilation_cubit/ventilation_cubit.dart';
import 'package:hall_manager/features/overview/presentation/models/level_device_state.dart';
import 'package:hall_manager/features/overview/presentation/widgets/level_control_card.dart';
import 'package:hall_manager/features/overview/presentation/widgets/manual_controls_list.dart';

class DynamicModeContent extends StatelessWidget {
  const DynamicModeContent({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeading(
          title: l10n.controls,
          actionLabel: l10n.levelsCount(LevelDeviceState.maxLevel),
        ),
        const SizedBox(height: 14),
        LevelControlCard<LightsCubit>(
          icon: Icons.lightbulb_outline,
          title: l10n.mainLights,
        ),
        const SizedBox(height: 12),
        LevelControlCard<VentilationCubit>(
          icon: Icons.air,
          title: l10n.ventilation,
        ),
        const SizedBox(height: 12),
        const ManualControlsList(),
        const SizedBox(height: 16),
        InfoNote(message: l10n.dynamicModeNote),
      ],
    );
  }
}