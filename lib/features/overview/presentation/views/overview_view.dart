import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hall_manager/core/l10n/l10n_x.dart';
import 'package:hall_manager/features/overview/presentation/controller/hall_mode_cubit/hall_mode_cubit.dart';
import 'package:hall_manager/features/overview/presentation/controller/lights_cubit/lights_cubit.dart';
import 'package:hall_manager/features/overview/presentation/controller/manual_controls_cubit/manual_controls_cubit.dart';
import 'package:hall_manager/features/overview/presentation/controller/quick_controls_cubit/quick_controls_cubit.dart';
import 'package:hall_manager/features/overview/presentation/widgets/hall_operating_mode_card.dart';
import 'package:hall_manager/features/overview/presentation/widgets/overview_body.dart';
import 'package:hall_manager/features/overview/presentation/widgets/overview_header.dart';

class OverviewView extends StatelessWidget {
  const OverviewView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => HallModeCubit(l10n: context.l10n)),
        BlocProvider(create: (_) => QuickControlsCubit()),
        BlocProvider(create: (_) => LightsCubit()),
        BlocProvider(create: (_) => ManualControlsCubit()),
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