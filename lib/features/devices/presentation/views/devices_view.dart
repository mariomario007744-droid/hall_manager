import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hall_manager/core/di/injection_container.dart';
import 'package:hall_manager/core/l10n/l10n_x.dart';
import 'package:hall_manager/core/widgets/screen_header.dart';
import 'package:hall_manager/features/devices/domain/use_cases/watch_device_snapshot_use_case.dart';
import 'package:hall_manager/features/devices/presentation/controller/device_filter_cubit/device_filter_cubit.dart';
import 'package:hall_manager/features/devices/presentation/controller/devices_cubit/devices_cubit.dart';
import 'package:hall_manager/features/devices/presentation/widgets/device_category_filter_bar.dart';
import 'package:hall_manager/features/devices/presentation/widgets/hall_dropdown.dart';
import 'package:hall_manager/features/devices/presentation/widgets/room_devices_section.dart';
import 'package:hall_manager/features/overview/domain/use_cases/overview_use_cases.dart';

class DevicesView extends StatelessWidget {
  const DevicesView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => DeviceFilterCubit()),
        BlocProvider(
          create: (context) => DevicesCubit(
            watch: getIt<WatchDeviceSnapshotUseCase>(),
            setMode: getIt<SetControlModeUseCase>(),
            setLight: getIt<SetLightLevelUseCase>(),
            setFan: getIt<SetFanLevelUseCase>(),
          ),
        ),
      ],
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ScreenHeader(title: context.l10n.navDevices),
              const SizedBox(height: 20),
              const HallDropdown(),
              const SizedBox(height: 18),
              const DeviceCategoryFilterBar(),
              const SizedBox(height: 24),
              const RoomDevicesSection(),
            ],
          ),
        ),
      ),
    );
  }
}
