import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hall_manager/core/di/injection_container.dart';
import 'package:hall_manager/features/overview/domain/use_cases/overview_use_cases.dart';
import 'package:hall_manager/features/overview/presentation/controller/hall_mode_cubit/hall_mode_cubit.dart';
import 'package:hall_manager/features/overview/presentation/controller/lights_cubit/lights_cubit.dart';
import 'package:hall_manager/features/overview/presentation/controller/manual_controls_cubit/manual_controls_cubit.dart';
import 'package:hall_manager/features/overview/presentation/controller/room_control_cubit/room_control_cubit.dart';
import 'package:hall_manager/features/overview/presentation/controller/room_status_cubit/room_status_cubit.dart';
import 'package:hall_manager/features/overview/presentation/controller/ventilation_cubit/ventilation_cubit.dart';
import 'package:hall_manager/features/overview/presentation/widgets/hall_operating_mode_card.dart';
import 'package:hall_manager/features/overview/presentation/widgets/overview_body.dart';
import 'package:hall_manager/features/overview/presentation/widgets/overview_header.dart';

class OverviewView extends StatelessWidget {
  const OverviewView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => RoomStatusCubit(getIt<WatchRoomStatusUseCase>()),
        ),
        BlocProvider(
          create: (_) => RoomControlCubit(
            watch: getIt<WatchRoomControlUseCase>(),
            setMode: getIt<SetControlModeUseCase>(),
            setLight: getIt<SetLightLevelUseCase>(),
            setFan: getIt<SetFanLevelUseCase>(),
          ),
        ),
        BlocProvider(
          create: (context) => HallModeCubit(context.read<RoomControlCubit>()),
        ),
      ],
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              OverviewHeader(),
              SizedBox(height: 20),
              HallOperatingModeCard(),
              SizedBox(height: 28),
              OverviewBody(),
            ],
          ),
        ),
      ),
    );
  }
}
