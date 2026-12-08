import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hall_manager/core/l10n/l10n_x.dart';
import 'package:hall_manager/core/theme/theme_x.dart';
import 'package:hall_manager/features/overview/presentation/controller/hall_mode_cubit/hall_mode_cubit.dart';
import 'package:hall_manager/features/overview/presentation/controller/hall_mode_cubit/hall_mode_state.dart';
import 'package:hall_manager/features/overview/presentation/widgets/mode_option.dart';

class ModeSwitcher extends StatelessWidget {
  const ModeSwitcher({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HallModeCubit, HallState>(
      builder: (context, state) {
        return Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: context.extra.heroSegment,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Row(
            children: [
              ModeOption(
                label: context.l10n.fixedMode,
                selected: state is HallFixedMode,
                onTap: () =>
                    context.read<HallModeCubit>().select(),
              ),
              ModeOption(
                label: context.l10n.dynamicMode,
                selected: state is HallDynamicMode,
                onTap: () =>
                    context.read<HallModeCubit>().select(),
              ),
            ],
          ),
        );
      },
    );
  }
}

