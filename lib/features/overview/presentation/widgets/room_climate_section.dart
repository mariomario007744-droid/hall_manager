import 'package:material_ui/material_ui.dart';
import 'package:hall_manager/core/l10n/l10n_x.dart';
import 'package:hall_manager/core/theme/theme_x.dart';
import 'package:hall_manager/core/widgets/section_heading.dart';
import 'package:hall_manager/features/overview/presentation/widgets/sensor_reading_card.dart';

class RoomClimateSection extends StatelessWidget {
  const RoomClimateSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    final readings = [
      (Icons.thermostat, '23.4°', l10n.temperature),
      (Icons.air, '42%', l10n.humidity),
      (Icons.people_outline, '18', l10n.occupancy),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeading(
          title: l10n.roomClimate,
          actionLabel: l10n.updatedNow,
          actionColor: context.extra.successAccent,
        ),
        const SizedBox(height: 14),
        SizedBox(
          height: 130,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: readings.length,
            separatorBuilder: (context, index) => const SizedBox(width: 12),
            itemBuilder: (context, i) {
              final r = readings[i];
              return ConstrainedBox(
                constraints: const BoxConstraints(minWidth: 100),
                child: SensorReadingCard(icon: r.$1, value: r.$2, label: r.$3),
              );
            },
          ),
        ),
      ],
    );
  }
}
