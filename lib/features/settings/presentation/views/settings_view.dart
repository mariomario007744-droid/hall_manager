// views/settings_view.dart
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hall_manager/core/l10n/l10n_x.dart';
import 'package:hall_manager/features/settings/presentation/controller/notifications_cubit/notifications_cubit.dart';
import 'package:hall_manager/features/settings/presentation/widgets/general_settings_section.dart';
import 'package:hall_manager/features/settings/presentation/widgets/profile_card.dart';
import 'package:hall_manager/features/settings/presentation/widgets/settings_header.dart';
import 'package:hall_manager/features/settings/presentation/widgets/settings_section_title.dart';
import 'package:hall_manager/features/settings/presentation/widgets/support_section.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return MultiBlocProvider(
      providers: [BlocProvider(create: (_) => NotificationsCubit())],
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SettingsHeader(),
              const SizedBox(height: 20),
              ProfileCard(
                email: FirebaseAuth.instance.currentUser?.email ?? '',
                roleLabel: l10n.profileRoleInstructor,
                onTap: () {},
              ),
              const SizedBox(height: 28),
              SettingsSectionTitle(title: l10n.settingsGeneral),
              const SizedBox(height: 14),
              const GeneralSettingsSection(),
              SettingsSectionTitle(title: l10n.support),
              const SizedBox(height: 14),
              const SupportSection(),
            ],
          ),
        ),
      ),
    );
  }
}
