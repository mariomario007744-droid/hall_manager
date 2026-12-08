import 'package:material_ui/material_ui.dart';
import 'package:hall_manager/core/l10n/l10n_x.dart';
import 'package:hall_manager/core/theme/theme_x.dart';
import 'package:hall_manager/core/utils/text_style.dart';

class EmptyLectures extends StatelessWidget {
  const EmptyLectures({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 16),
      decoration: BoxDecoration(
        color: context.colors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: context.colors.outline),
      ),
      child: Column(
        children: [
          Icon(
            Icons.event_available_outlined,
            size: 28,
            color: context.extra.textHint,
          ),
          const SizedBox(height: 10),
          Text(
            context.l10n.noLecturesForDay,
            textAlign: TextAlign.center,
            style: Styles.fontSize12.copyWith(
              fontWeight: FontWeight.w400,
              color: context.extra.textHint,
            ),
          ),
        ],
      ),
    );
  }
}