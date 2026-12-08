import 'package:material_ui/material_ui.dart';
import 'package:hall_manager/core/theme/app_colors.dart';
import 'package:hall_manager/features/devices/presentation/widgets/device_switch.dart';
import 'package:hall_manager/features/devices/presentation/widgets/fan_icon.dart';

class DeviceRowItem extends StatelessWidget {
  const DeviceRowItem({
    super.key,
    required this.name,
    required this.subtitle,
    required this.isOn,
    required this.icon,
    required this.onChanged,
    this.onTap,
    this.showDivider = true,
  });

  final String name;
  final String subtitle;
  final bool isOn;
  final IconData icon;
  final ValueChanged<bool> onChanged;
  final VoidCallback? onTap;
  final bool showDivider;

  bool get _isVentilation =>
      name.toLowerCase().contains('ventilation') ||
      icon == Icons.toys_outlined ||
      icon == Icons.toys ||
      icon == Icons.air;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF3F0FF),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: _isVentilation
                        ? const FanIcon(size: 22, color: AppColors.primary)
                        : Icon(
                            icon,
                            color: AppColors.primary,
                            size: 22,
                          ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        name,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                DeviceSwitch(
                  value: isOn,
                  onChanged: onChanged,
                ),
              ],
            ),
          ),
        ),
        if (showDivider)
          const Divider(
            height: 1,
            indent: 74,
            endIndent: 16,
            color: AppColors.border,
          ),
      ],
    );
  }
}
