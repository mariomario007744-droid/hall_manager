import 'package:material_ui/material_ui.dart';
import 'package:hall_manager/core/theme/app_colors.dart';

class EmergencyWarning extends StatelessWidget {
  const EmergencyWarning({
    super.key,
    this.message = 'Simulated devices only. No physical hardware is connected.',
  });

  final String message;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const Icon(
          Icons.info_outline_rounded,
          size: 18,
          color: AppColors.textHint,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            message,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: AppColors.textHint,
            ),
          ),
        ),
      ],
    );
  }
}
