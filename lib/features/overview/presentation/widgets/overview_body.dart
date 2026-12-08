import 'package:material_ui/material_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hall_manager/features/overview/presentation/controller/hall_mode_cubit/hall_mode_cubit.dart';
import 'package:hall_manager/features/overview/presentation/controller/hall_mode_cubit/hall_mode_state.dart';
import 'package:hall_manager/features/overview/presentation/widgets/dynamic_mode_content.dart';
import 'package:hall_manager/features/overview/presentation/widgets/fixed_mode_content.dart';

class OverviewBody extends StatelessWidget {
  const OverviewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HallModeCubit, HallState?>(
      builder: (context, mode) {
        return mode is HallDynamicMode
            ? const DynamicModeContent()
            : const FixedModeContent();
      },
    );
  }
}
