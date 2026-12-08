import 'package:material_ui/material_ui.dart';
import 'package:hall_manager/core/theme/theme_x.dart';
import 'package:hall_manager/core/utils/text_style.dart';

class InfoNote extends StatelessWidget {
  const InfoNote({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(Icons.info_outline, size: 16, color: context.extra.textHint),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            message,
            style: Styles.fontSize10.copyWith(
              fontSize: 11,
              color: context.extra.textHint,
            ),
          ),
        ),
      ],
    );
  }
}