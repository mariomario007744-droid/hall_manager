import 'package:material_ui/material_ui.dart';
import 'package:hall_manager/core/utils/text_style.dart';

class LabeledField extends StatelessWidget {
  const LabeledField({super.key, required this.label,});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Styles.fontSize12,
        ),
        const SizedBox(height: 8),
      ],
    );
  }
}