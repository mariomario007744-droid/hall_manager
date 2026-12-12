import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hall_manager/core/l10n/l10n_x.dart';
import 'package:hall_manager/core/utils/app_router/app_route_names.dart';
import 'package:hall_manager/features/settings/presentation/widgets/settings_section.dart';
import 'package:hall_manager/features/settings/presentation/widgets/settings_tile.dart';

class SupportSection extends StatelessWidget {
  const SupportSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return SettingsSection(
      children: [
        SettingsTile(
          icon: Icons.help_outline,
          title: l10n.reportAProblem,
          trailing: const Icon(Icons.chevron_right),
          subtitle: l10n.reportProblemDescription,
          onTap: () => context.pushNamed(AppRouteNames.reportProblem),
        ),
      ],
    );
  }
}
