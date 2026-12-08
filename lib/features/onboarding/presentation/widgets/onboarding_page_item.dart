// widgets/onboarding_page_item.dart
import 'package:material_ui/material_ui.dart';
import 'package:hall_manager/core/l10n/l10n_x.dart';
import 'package:hall_manager/core/theme/theme_x.dart';
import 'package:hall_manager/core/utils/text_style.dart';
import 'package:hall_manager/features/onboarding/presentation/models/onboarding_page_model.dart';

class OnboardingPageItem extends StatelessWidget {
  const OnboardingPageItem({
    super.key,
    required this.page,
    required this.number,
  });

  final OnboardingPageModel page;
  final int number;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: context.colors.primaryContainer,
              borderRadius: BorderRadius.circular(28),
            ),
            child: Image.asset(page.image, fit: BoxFit.contain),
          ),
        ),
        const SizedBox(height: 28),
        Text(
          '0$number  /  ${context.l10n.smarterSpaces}',
          style: Styles.fontSize10.copyWith(
            fontWeight: FontWeight.w600,
            letterSpacing: 0.8,
            color: context.colors.primary,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          page.title,
          textAlign: TextAlign.center,
          style: Styles.fontSize24.copyWith(
            fontSize: 20,
            color: context.colors.onSurface,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          page.description,
          textAlign: TextAlign.center,
          style: Styles.fontSize12.copyWith(
            fontWeight: FontWeight.w400,
            color: context.colors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}