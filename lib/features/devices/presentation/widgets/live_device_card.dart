import 'package:flutter/material.dart';
import 'package:hall_manager/core/l10n/l10n_x.dart';
import 'package:hall_manager/core/theme/theme_x.dart';
import 'package:hall_manager/core/utils/text_style.dart';
import 'package:hall_manager/features/devices/domain/entities/live_device.dart';
import 'package:hall_manager/features/devices/presentation/models/live_device.dart';
import 'package:hall_manager/core/constants/device_levels.dart';

class LiveDeviceCard extends StatelessWidget {
  const LiveDeviceCard({
    super.key,
    required this.device,
    required this.level,
    required this.onToggle,
    required this.onTap,
  });

  final LiveDevice device;
  final int level;
  final VoidCallback onToggle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final on = level > DeviceLevels.off;
    final iconColor = on ? Colors.white : context.extra.textHint;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        color: on ? context.colors.primaryContainer : context.colors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: on ? context.extra.primaryBorder : context.colors.outline,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(18),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: on
                            ? context.colors.primary
                            : context.extra.subtle,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Center(
                        child: device == LiveDevice.fan
                            ? const Icon(
                                Icons.air,
                                size: 20,
                                color: Colors.white,
                              )
                            : Icon(device.icon, size: 22, color: iconColor),
                      ),
                    ),
                    Switch(value: on, onChanged: (_) => onToggle()),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      device.title(l10n),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Styles.fontSize14.copyWith(
                        fontWeight: FontWeight.w600,
                        color: context.colors.onSurface,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      on ? l10n.levelLabel(level) : l10n.off,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Styles.fontSize12.copyWith(
                        fontWeight: FontWeight.w400,
                        color: on
                            ? context.colors.primary
                            : context.extra.textHint,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
