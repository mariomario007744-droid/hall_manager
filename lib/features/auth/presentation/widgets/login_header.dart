import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hall_manager/core/l10n/l10n_x.dart';
import 'package:hall_manager/core/utils/app_assets.dart';
import 'package:hall_manager/core/utils/text_style.dart';

class LoginHeader extends StatelessWidget {
  const LoginHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.l10n.appName,
          style: Styles.fontSize10,
        ),
        const SizedBox(height: 32),
        SvgPicture.asset(AppAssets.logo),
        const SizedBox(height: 24),
        Text(context.l10n.welcomeBack, style: Styles.fontSize24),
        const SizedBox(height: 4),
        Text(
          context.l10n.signInSubtitle,
          style: Styles.fontSize14,
        ),
      ],
    );
  }
}