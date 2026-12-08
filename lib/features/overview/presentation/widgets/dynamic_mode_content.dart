import 'package:material_ui/material_ui.dart';
import 'package:hall_manager/features/overview/presentation/widgets/quick_controls_section.dart';
import 'package:hall_manager/features/overview/presentation/widgets/room_climate_section.dart';

class DynamicModeContent extends StatelessWidget {
  const DynamicModeContent({super.key});

  @override
  Widget build(BuildContext context) {
   return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RoomClimateSection(),
        SizedBox(height: 28),
        QuickControlsSection(),
      ],
    );
  }
}