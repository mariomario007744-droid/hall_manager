import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hall_manager/core/l10n/l10n_x.dart';
import 'package:hall_manager/features/overview/domain/entities/control_mode.dart';
import 'package:hall_manager/features/overview/presentation/controller/room_control_cubit/room_control_cubit.dart';
import 'package:hall_manager/features/overview/presentation/controller/room_control_cubit/room_control_state.dart';
import 'package:hall_manager/features/overview/presentation/widgets/dynamic_mode_content.dart';
import 'package:hall_manager/features/overview/presentation/widgets/fixed_mode_content.dart';
import 'package:hall_manager/features/overview/presentation/widgets/overview_error_view.dart';

class OverviewBody extends StatelessWidget {
  const OverviewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RoomControlCubit, RoomControlState>(
      listenWhen: (prev, curr) =>
          curr is RoomControlLoaded &&
          curr.writeFailure != null &&
          (prev is! RoomControlLoaded ||
              prev.writeFailure != curr.writeFailure),
      listener: (context, _) => ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.controlWriteError)),
      ),
      builder: (context, state) => switch (state) {
        RoomControlLoading() => const Padding(
          padding: EdgeInsets.symmetric(vertical: 40),
          child: Center(child: CircularProgressIndicator()),
        ),
        RoomControlError(:final failure) => OverviewErrorView(
          failure: failure,
          onRetry: () => context.read<RoomControlCubit>().retry(),
        ),
        RoomControlLoaded(:final control) => switch (control.mode) {
          ControlMode.automatic => const FixedModeContent(),
          ControlMode.manual => DynamicModeContent(control: control),
        },
      },
    );
  }
}