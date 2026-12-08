// widgets/splash_content.dart
import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hall_manager/core/l10n/l10n_x.dart';
import 'package:hall_manager/core/theme/theme_x.dart';
import 'package:hall_manager/core/utils/app_assets.dart';
import 'package:hall_manager/core/utils/text_style.dart';
import 'package:hall_manager/core/widgets/page_dots.dart';

class SplashContent extends StatelessWidget {
  const SplashContent({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
      child: Column(
        children: [
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: Text(
              l10n.appName,
              style: Styles.fontSize10.copyWith(
                fontWeight: FontWeight.w600,
                letterSpacing: 0.6,
                color: context.colors.onSurfaceVariant,
              ),
            ),
          ),
          const Spacer(),
          SvgPicture.asset(AppAssets.logo, width: 80, height: 80),
          const SizedBox(height: 20),
          Text(
            l10n.splashTitle,
            style: Styles.fontSize24.copyWith(
              fontSize: 20,
              color: context.colors.onSurface,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            l10n.splashTagline,
            style: Styles.fontSize12.copyWith(
              fontWeight: FontWeight.w400,
              color: context.colors.onSurfaceVariant,
            ),
          ),
          const Spacer(),
          const PageDots(count: 3, index: 0),
          const SizedBox(height: 12),
          Text(
            l10n.splashFooter,
            style: Styles.fontSize10.copyWith(color: context.extra.textHint),
          ),
        ],
      ),
    );
  }
}