// widgets/main_lights_card.dart
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hall_manager/core/l10n/l10n_x.dart';
import 'package:hall_manager/core/theme/theme_x.dart';
import 'package:hall_manager/core/utils/text_style.dart';
import 'package:hall_manager/features/overview/presentation/controller/lights_cubit/lights_cubit.dart';
import 'package:hall_manager/features/overview/presentation/models/lights_state.dart';

class MainLightsCard extends StatelessWidget {
  const MainLightsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LightsCubit, LightsState>(
      builder: (context, lights) {
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: context.colors.primaryContainer,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: context.extra.primaryBorder),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Icon(
                    Icons.lightbulb_outline,
                    size: 20,
                    color: context.colors.primary,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      'Main lights',
                      style: Styles.fontSize14.copyWith(
                        fontWeight: FontWeight.w600,
                        color: context.colors.onSurface,
                      ),
                    ),
                  ),
                  Switch(
                    value: lights.isOn,
                    onChanged: (_) => context.read<LightsCubit>().toggle(),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Text(
                    context.l10n.brightness,
                    style: Styles.fontSize12.copyWith(
                      fontWeight: FontWeight.w400,
                      color: context.extra.textHint,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '${lights.brightness.round()}%',
                    style: Styles.fontSize12.copyWith(
                      color: context.colors.primary,
                    ),
                  ),
                ],
              ),
              Slider(
                value: lights.brightness,
                min: 0,
                max: 100,
                onChanged: lights.isOn
                    ? context.read<LightsCubit>().setBrightness
                    : null,
              ),
            ],
          ),
        );
      },
    );
  }
}