// widgets/room_devices_section.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hall_manager/core/constants/device_levels.dart';
import 'package:hall_manager/core/l10n/l10n_x.dart';
import 'package:hall_manager/core/theme/theme_x.dart';
import 'package:hall_manager/core/utils/text_style.dart';
import 'package:hall_manager/core/widgets/level_control_card.dart';
import 'package:hall_manager/core/widgets/section_heading.dart';
import 'package:hall_manager/features/devices/domain/entities/live_device.dart';
import 'package:hall_manager/features/devices/presentation/controller/device_filter_cubit/device_filter_cubit.dart';
import 'package:hall_manager/features/devices/presentation/controller/devices_cubit/devices_cubit.dart';
import 'package:hall_manager/features/devices/presentation/controller/devices_cubit/devices_state.dart';
import 'package:hall_manager/features/devices/presentation/models/device_category.dart';
import 'package:hall_manager/features/devices/presentation/models/live_device.dart';
import 'package:hall_manager/features/overview/presentation/widgets/overview_error_view.dart';

class RoomDevicesSection extends StatelessWidget {
  const RoomDevicesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final filter = context.watch<DeviceFilterCubit>().state;

    return BlocBuilder<DevicesCubit, DevicesState>(
      builder: (context, state) {
        final cubit = context.read<DevicesCubit>();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionHeading(
              title: l10n.roomDevices,
              actionLabel: switch (state) {
                DevicesLoaded(:final canControl) =>
                  canControl ? l10n.dynamicMode : l10n.fixedMode,
                _ => '',
              },
              onActionTap: state is DevicesLoaded ? cubit.toggleMode : null,
            ),
            const SizedBox(height: 12),
            switch (state) {
              DevicesLoading() => const Padding(
                padding: EdgeInsets.symmetric(vertical: 40),
                child: Center(child: CircularProgressIndicator()),
              ),
              DevicesError(:final failure) => OverviewErrorView(
                failure: failure,
                onRetry: cubit.retry,
              ),
              final DevicesLoaded loaded => _DevicesBody(
                state: loaded,
                filter: filter,
              ),
            },
          ],
        );
      },
    );
  }
}

class _DevicesBody extends StatelessWidget {
  const _DevicesBody({required this.state, required this.filter});

  final DevicesLoaded state;
  final DeviceCategory filter;

  void _toggle(BuildContext context, LiveDevice device) {
    if (!state.canControl) {
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            content: Text(context.l10n.controlsLockedHint),
            duration: const Duration(seconds: 2),
          ),
        );
      return;
    }
    context.read<DevicesCubit>().toggle(device);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final all = LiveDevice.values;
    final devices = all.where(filter.matches).toList();
    final poweredCount = all
        .where((d) => state.levelOf(d) > DeviceLevels.off)
        .length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.devicesSummary(all.length, poweredCount),
          style: Styles.fontSize12.copyWith(
            fontWeight: FontWeight.w400,
            color: context.colors.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 14),
        for (final device in devices) ...[
          LevelControlCard(
            icon: device == LiveDevice.fan
                ? const Icon(Icons.air, size: 20, color: Colors.white)
                : Icon(device.icon, size: 20, color: Colors.white),
            title: device.title(l10n),
            level: state.levelOf(device),
            onToggle: () => _toggle(context, device),
            onLevelChanged: (v) =>
                context.read<DevicesCubit>().setLevel(device, v),
            enabled: state.canControl,
          ),
          const SizedBox(height: 12),
        ],
      ],
    );
  }
}
