import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hall_manager/core/l10n/l10n_x.dart';
import 'package:hall_manager/core/theme/theme_x.dart';
import 'package:hall_manager/core/utils/text_style.dart';
import 'package:hall_manager/features/overview/presentation/controller/level_device_cubit/level_device_cubit.dart';
import 'package:hall_manager/features/overview/presentation/models/level_device_state.dart';
import 'package:hall_manager/features/overview/presentation/widgets/level_selector.dart';

class LevelControlCard<C extends LevelDeviceCubit> extends StatelessWidget {
  const LevelControlCard({
    super.key,
    required this.icon,
    required this.title,
  });

  final IconData icon;
  final String title;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<C, LevelDeviceState>(
      builder: (context, state) {
        final on = state.isOn;
        final cubit = context.read<C>();

        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: on ? context.colors.primaryContainer : context.colors.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: on ? context.extra.primaryBorder : context.colors.outline,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: on ? context.colors.primary : context.extra.subtle,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      icon,
                      size: 20,
                      color: on ? Colors.white : context.extra.textHint,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      title,
                      style: Styles.fontSize14.copyWith(
                        fontWeight: FontWeight.w600,
                        color: context.colors.onSurface,
                      ),
                    ),
                  ),
                  Switch(value: on, onChanged: (_) => cubit.toggle()),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                context.l10n.levelLabel(state.level),
                style: Styles.fontSize12.copyWith(
                  fontWeight: FontWeight.w500,
                  color: on ? context.colors.primary : context.extra.textHint,
                ),
              ),
              const SizedBox(height: 8),
              LevelSelector(
                level: state.level,
                enabled: on,
                onSelected: cubit.setLevel,
              ),
            ],
          ),
        );
      },
    );
  }
}