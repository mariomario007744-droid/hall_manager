import 'package:material_ui/material_ui.dart';
import 'package:hall_manager/core/theme/app_colors.dart';
import 'package:hall_manager/features/devices/presentation/widgets/device_switch.dart';
import 'package:hall_manager/features/devices/presentation/widgets/fan_icon.dart';

class DeviceCard extends StatelessWidget {
  const DeviceCard({
    super.key,
    required this.name,
    required this.statusText,
    required this.isOn,
    required this.icon,
    required this.onChanged,
    this.onTap,
  });

  final String name;
  final String statusText;
  final bool isOn;
  final IconData icon;
  final ValueChanged<bool> onChanged;
  final VoidCallback? onTap;

  bool get _isVentilation =>
      name.toLowerCase().contains('ventilation') ||
      icon == Icons.toys_outlined ||
      icon == Icons.toys ||
      icon == Icons.air;

  @override
  Widget build(BuildContext context) {
    final iconColor = isOn ? Colors.white : AppColors.textHint;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        color: isOn ? const Color(0xFFF3F0FF) : Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isOn ? const Color(0xFFE8E2FF) : AppColors.border,
          width: 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          onTap: onTap ?? () => onChanged(!isOn),
          borderRadius: BorderRadius.circular(18),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: isOn
                            ? AppColors.primary
                            : const Color(0xFFF0F1F5),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Center(
                        child: _isVentilation
                            ? FanIcon(size: 22, color: iconColor)
                            : Icon(
                                icon,
                                size: 22,
                                color: iconColor,
                              ),
                      ),
                    ),
                    DeviceSwitch(
                      value: isOn,
                      onChanged: onChanged,
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                        height: 1.2,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      statusText,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: AppColors.textHint,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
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
