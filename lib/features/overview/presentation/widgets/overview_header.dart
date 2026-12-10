import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hall_manager/core/l10n/l10n_x.dart';
import 'package:hall_manager/core/theme/theme_x.dart';
import 'package:hall_manager/core/utils/text_style.dart';
import 'package:hall_manager/core/widgets/notification_button.dart';
import 'package:hall_manager/features/overview/presentation/controller/hall_mode_cubit/hall_mode_cubit.dart';
import 'package:hall_manager/features/overview/presentation/controller/hall_mode_cubit/hall_mode_state.dart';

class OverviewHeader extends StatelessWidget {
  const OverviewHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.appName,
                style: Styles.fontSize10.copyWith(
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.6,
                  color: context.colors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 2),
              BlocBuilder<HallModeCubit, HallModeState>(
                builder: (context, state) {
                  final title = switch (state) {
                    HallModeLoading() => l10n.navOverview,
                    HallFixedMode() => l10n.fixedModeTitle,
                    HallDynamicMode() => l10n.dynamicModeTitle,
                  };

                  return Text(
                    title,
                    style: Styles.fontSize24.copyWith(
                      fontWeight: FontWeight.w700,
                      color: context.colors.onSurface,
                    ),
                  );
                },
              ),
            ],
          ),
        ),
        const NotificationButton(),
      ],
    );
  }
}