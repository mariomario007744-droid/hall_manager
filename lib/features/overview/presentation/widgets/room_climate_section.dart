import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hall_manager/core/l10n/l10n_x.dart';
import 'package:hall_manager/core/theme/theme_x.dart';
import 'package:hall_manager/core/widgets/section_heading.dart';
import 'package:hall_manager/features/overview/domain/entities/device_levels.dart';
import 'package:hall_manager/features/overview/domain/entities/room_status.dart';
import 'package:hall_manager/features/overview/presentation/controller/room_status_cubit/room_status_cubit.dart';
import 'package:hall_manager/features/overview/presentation/controller/room_status_cubit/room_status_state.dart';
import 'package:hall_manager/features/overview/presentation/widgets/overview_error_view.dart';
import 'package:hall_manager/features/overview/presentation/widgets/sensor_reading_card.dart';

class RoomClimateSection extends StatelessWidget {
  const RoomClimateSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeading(
          title: l10n.roomClimate,
          actionLabel: l10n.updatedNow,
          actionColor: context.extra.successAccent,
        ),
        const SizedBox(height: 14),
        BlocBuilder<RoomStatusCubit, RoomStatusState>(
          builder: (context, state) => switch (state) {
            RoomStatusLoading() => const Padding(
              padding: EdgeInsets.symmetric(vertical: 24),
              child: Center(child: CircularProgressIndicator()),
            ),
            RoomStatusError(:final failure) => OverviewErrorView(
              failure: failure,
              onRetry: () => context.read<RoomStatusCubit>().retry(),
            ),
            RoomStatusLoaded(:final status) => _Readings(status: status),
          },
        ),
      ],
    );
  }
}

class _Readings extends StatelessWidget {
  const _Readings({required this.status});

  final RoomStatus status;

  String _level(BuildContext context, int level) => level == DeviceLevels.off
      ? context.l10n.off
      : '$level/${DeviceLevels.max}';

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Column(
      children: [
        IntrinsicHeight(
          child: Row(
            children: [
              Expanded(
                child: SensorReadingCard(
                  icon: Icons.thermostat,
                  value: '${status.temperature.toStringAsFixed(1)}°',
                  label: l10n.temperature,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: SensorReadingCard(
                  icon: Icons.people_outline,
                  value: '${status.students}',
                  label: l10n.occupancy,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        IntrinsicHeight(
          child: Row(
            children: [
              Expanded(
                child: SensorReadingCard(
                  icon: Icons.lightbulb_outline,
                  value: _level(context, status.lightLevel),
                  label: l10n.mainLights,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: SensorReadingCard(
                  icon: Icons.air,
                  value: _level(context, status.fanLevel),
                  label: l10n.ventilation,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}