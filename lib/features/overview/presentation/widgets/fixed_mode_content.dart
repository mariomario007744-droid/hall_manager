import 'package:material_ui/material_ui.dart';
import 'package:hall_manager/core/l10n/l10n_x.dart';
import 'package:hall_manager/core/widgets/section_heading.dart';
import 'package:hall_manager/core/widgets/info_note.dart';
import 'package:hall_manager/features/overview/presentation/widgets/main_lights_card.dart';
import 'package:hall_manager/features/overview/presentation/widgets/manual_controls_list.dart';

class FixedModeContent extends StatelessWidget {
  const FixedModeContent({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeading(
          title: l10n.manualControls,
          actionLabel: l10n.fixedMode,
        ),
        const SizedBox(height: 14),
        const MainLightsCard(),
        const SizedBox(height: 12),
        const ManualControlsList(),
        const SizedBox(height: 16),
        InfoNote(message: l10n.fixedModeNote),
      ],
    );
  }
}