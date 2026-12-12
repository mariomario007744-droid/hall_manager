import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hall_manager/core/l10n/l10n_x.dart';
import 'package:hall_manager/core/widgets/info_note.dart';
import 'package:hall_manager/core/widgets/section_heading.dart';
import 'package:hall_manager/core/constants/device_levels.dart';
import 'package:hall_manager/features/overview/domain/entities/room_control.dart';
import 'package:hall_manager/features/overview/presentation/controller/room_control_cubit/room_control_cubit.dart';
import 'package:hall_manager/core/widgets/level_control_card.dart';

class DynamicModeContent extends StatelessWidget {
  const DynamicModeContent({super.key, required this.control});

  final RoomControl control;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<RoomControlCubit>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeading(
          title: l10n.controls,
          actionLabel: l10n.levelsCount(DeviceLevels.max),
        ),
        const SizedBox(height: 14),
        LevelControlCard(
          icon: const Icon(
            Icons.lightbulb_outline,
            size: 20,
            color: Colors.white,
          ),
          title: l10n.mainLights,
          level: control.lightLevel,
          onToggle: cubit.toggleLight,
          onLevelChanged: cubit.setLight,
        ),
        const SizedBox(height: 12),
        LevelControlCard(
          icon: const Icon(
            Icons.air,
            size: 20,
            color: Colors.white,
          ),
          title: l10n.ventilation,
          level: control.fanLevel,
          onToggle: cubit.toggleFan,
          onLevelChanged: cubit.setFan,
        ),
        const SizedBox(height: 16),
        InfoNote(message: l10n.dynamicModeNote),
      ],
    );
  }
}
