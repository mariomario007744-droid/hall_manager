import 'package:material_ui/material_ui.dart';
import 'package:hall_manager/core/l10n/l10n_x.dart';
import 'package:hall_manager/core/widgets/info_note.dart';
import 'package:hall_manager/features/overview/presentation/widgets/room_climate_section.dart';

class FixedModeContent extends StatelessWidget {
  const FixedModeContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const RoomClimateSection(),
        const SizedBox(height: 16),
        InfoNote(message: context.l10n.fixedModeNote),
      ],
    );
  }
}