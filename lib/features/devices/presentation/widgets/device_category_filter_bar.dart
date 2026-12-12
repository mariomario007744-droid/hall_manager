import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hall_manager/core/l10n/l10n_x.dart';
import 'package:hall_manager/core/theme/theme_x.dart';
import 'package:hall_manager/core/utils/text_style.dart';
import 'package:hall_manager/features/devices/presentation/controller/device_filter_cubit/device_filter_cubit.dart';
import 'package:hall_manager/features/devices/presentation/models/device_category.dart';

class DeviceCategoryFilterBar extends StatelessWidget {
  const DeviceCategoryFilterBar({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final selected = context.watch<DeviceFilterCubit>().state;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final category in DeviceCategory.values)
            Padding(
              padding: const EdgeInsetsDirectional.only(end: 10),
              child: _CategoryChip(
                label: category.label(l10n),
                selected: category == selected,
                onTap: () => context.read<DeviceFilterCubit>().select(category),
              ),
            ),
        ],
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? context.colors.primary : context.colors.surface,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: selected ? context.colors.primary : context.colors.outline,
          ),
        ),
        child: Text(
          label,
          style: Styles.fontSize14.copyWith(
            fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
            color: selected ? context.colors.onPrimary : context.extra.textHint,
          ),
        ),
      ),
    );
  }
}