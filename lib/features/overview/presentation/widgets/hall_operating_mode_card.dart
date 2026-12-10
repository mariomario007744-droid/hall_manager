import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hall_manager/core/l10n/l10n_x.dart';
import 'package:hall_manager/core/theme/app_colors.dart';
import 'package:hall_manager/core/theme/theme_x.dart';
import 'package:hall_manager/core/utils/text_style.dart';
import 'package:hall_manager/features/overview/presentation/controller/hall_mode_cubit/hall_mode_cubit.dart';
import 'package:hall_manager/features/overview/presentation/controller/hall_mode_cubit/hall_mode_state.dart';
import 'package:hall_manager/features/overview/presentation/widgets/mode_switcher.dart';
import 'package:hall_manager/features/overview/presentation/widgets/simulated_chip.dart';

class HallOperatingModeCard extends StatelessWidget {
  const HallOperatingModeCard({super.key});

  @override
  Widget build(BuildContext context) {
    final extra = context.extra;
    final l10n = context.l10n;
    return BlocBuilder<HallModeCubit, HallModeState>(
      builder: (context, state) {
            final (title, subtitle, hint) = switch (state) {
      HallDynamicMode() => (
        l10n.dynamicMode,
        l10n.dynamicModeSubtitle,
        l10n.automationHint,
      ),
      HallFixedMode() || HallModeLoading() => (
        l10n.fixedMode,
        l10n.fixedModeSubtitle,
        l10n.fixedModeHint,
      ),
    };

        return Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: AppColors.heroGradient,
            borderRadius: BorderRadius.circular(28),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'Hall A-204',
                    style: Styles.fontSize14.copyWith(
                      color: extra.heroTextMuted,
                    ),
                  ),
                  const Spacer(),
                  const SimulatedChip(),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                title,
                style: Styles.fontSize24.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: Styles.fontSize14.copyWith(color: extra.heroTextMuted),
              ),
              const SizedBox(height: 16),
              const ModeSwitcher(),
              const SizedBox(height: 14),
              Text(
                hint,
                style: Styles.fontSize12.copyWith(
                  fontWeight: FontWeight.w400,
                  color: extra.heroTextMuted,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
