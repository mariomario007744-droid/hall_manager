import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hall_manager/core/l10n/l10n_x.dart';
import 'package:hall_manager/core/theme/theme_cubit.dart';
import 'package:hall_manager/core/utils/app_router/app_route_names.dart';
import 'package:hall_manager/core/utils/text_style.dart';
import 'package:hall_manager/core/theme/theme_x.dart';
import 'package:hall_manager/features/settings/presentation/controller/notifications_cubit/notifications_cubit.dart';
import 'package:hall_manager/features/settings/presentation/widgets/language_picker_sheet.dart';
import 'package:hall_manager/features/settings/presentation/widgets/settings_section.dart';
import 'package:hall_manager/features/settings/presentation/widgets/settings_tile.dart';

class GeneralSettingsSection extends StatelessWidget {
  const GeneralSettingsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return SettingsSection(
      children: [
        SettingsTile(
          icon: Icons.translate,
          title: l10n.language,
          trailing: Text(
            isArabic ? 'العربية' : 'English',
            style: Styles.fontSize12.copyWith(
              fontWeight: FontWeight.w400,
              color: context.extra.textHint,
            ),
          ),
          onTap: () => showLanguagePicker(context),
        ),
        BlocBuilder<NotificationsCubit, bool>(
          builder: (context, enabled) => SettingsTile(
            icon: Icons.notifications_none_outlined,
            title: l10n.notifications,
            subtitle: l10n.notificationsSubtitle,
            trailing: Switch(
              value: enabled,
              onChanged: (_) => context.read<NotificationsCubit>().toggle(),
            ),
          ),
        ),
        BlocBuilder<ThemeCubit, ThemeMode>(
          builder: (context, themeMode) => SettingsTile(
            icon: Icons.dark_mode_outlined,
            title: l10n.darkAppearance,
            trailing: Switch(
              value: themeMode == ThemeMode.dark,
              onChanged: (v) => context.read<ThemeCubit>().setDark(v),
            ),
          ),
        ),
        SettingsTile(
            icon: Icons.logout,
            title: l10n.logOut,
            trailing: const Icon(Icons.chevron_right),
            isReadIcon: true,
            onTap: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: Text(l10n.logOut),
                  content: Text(l10n.logOutConfirmation),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: Text(l10n.cancel),
                    ),
                    TextButton(
                      onPressed: () {
                        FirebaseAuth.instance.signOut();
                        context.pop(context);
                        context.goNamed(AppRouteNames.login);
                      },
                      child: Text(l10n.confirm),
                    ),
                  ],
                ),
              );
            }
          ),
      ],
    );
  }
}