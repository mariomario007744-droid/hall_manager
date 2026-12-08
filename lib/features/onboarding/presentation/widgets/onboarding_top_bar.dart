// widgets/onboarding_top_bar.dart
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:hall_manager/core/l10n/l10n_x.dart';
import 'package:hall_manager/core/theme/theme_x.dart';
import 'package:hall_manager/core/utils/app_router/app_route_names.dart';
import 'package:hall_manager/core/utils/text_style.dart';

class OnboardingTopBar extends StatelessWidget {
  const OnboardingTopBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            context.l10n.appName,
            style: Styles.fontSize10.copyWith(
              fontWeight: FontWeight.w600,
              letterSpacing: 0.6,
              color: context.colors.onSurfaceVariant,
            ),
          ),
        ),
        GestureDetector(
          onTap: () => context.goNamed(AppRouteNames.login),
          child: Text(
            context.l10n.skip,
            style: Styles.fontSize12.copyWith(
              fontWeight: FontWeight.w500,
              color: context.colors.primary,
            ),
          ),
        ),
      ],
    );
  }
}