import 'package:flutter/material.dart';
import 'package:hall_manager/core/theme/app_colors.dart';
import 'package:hall_manager/core/widgets/app_notification_button.dart';
import 'package:hall_manager/features/devices/presentation/views/room_selection_view.dart';
import 'package:hall_manager/features/settings/presentation/widgets/settings_section.dart';
import 'package:hall_manager/features/settings/presentation/widgets/settings_switch_tile.dart';
import 'package:hall_manager/features/settings/presentation/widgets/settings_tile.dart';

class SettingsView extends StatefulWidget {
  const SettingsView({super.key});

  @override
  State<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends State<SettingsView> {
  bool _notificationsEnabled = true;
  bool _darkAppearanceEnabled = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'SMART LECTURE HALL',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.8,
                          color: AppColors.textHint,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Settings',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                          height: 1.2,
                        ),
                      ),
                    ],
                  ),
                  AppNotificationButton(),
                ],
              ),

              const SizedBox(height: 20),

              // Hall Room Card
              Container(
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.border, width: 1),
                ),
                child: SettingsTile(
                  title: 'Hall A-204',
                  subtitle: 'Smart Lecture Hall',
                  icon: Icons.domain_rounded,
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const RoomSelectionView(),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 24),

              // General Section
              SettingsSection(
                title: 'General',
                children: [
                  SettingsTile(
                    title: 'Language',
                    icon: Icons.translate_rounded,
                    valueText: 'English',
                    showDivider: true,
                    onTap: () {},
                  ),
                  SettingsSwitchTile(
                    title: 'Notifications',
                    subtitle: 'Room alerts and lecture reminders',
                    icon: Icons.notifications_none_rounded,
                    value: _notificationsEnabled,
                    showDivider: true,
                    onChanged: (v) {
                      setState(() {
                        _notificationsEnabled = v;
                      });
                    },
                  ),
                  SettingsSwitchTile(
                    title: 'Dark appearance',
                    icon: Icons.dark_mode_outlined,
                    value: _darkAppearanceEnabled,
                    onChanged: (v) {
                      setState(() {
                        _darkAppearanceEnabled = v;
                      });
                    },
                  ),
                ],
              ),

              // System Section
              SettingsSection(
                title: 'System',
                children: [
                  SettingsTile(
                    title: 'Operating mode',
                    icon: Icons.tune_rounded,
                    valueText: 'Dynamic',
                    showDivider: true,
                    onTap: () {},
                  ),
                  SettingsTile(
                    title: 'Connection',
                    subtitle: 'No hardware interface connected',
                    icon: Icons.wifi_off_rounded,
                    valueText: 'Simulated',
                    showDivider: true,
                    onTap: () {},
                  ),
                  SettingsTile(
                    title: 'Reset simulation',
                    subtitle: 'Restore default room settings',
                    icon: Icons.rotate_left_rounded,
                    onTap: () {},
                  ),
                ],
              ),

              // About Section
              SettingsSection(
                children: [
                  SettingsTile(
                    title: 'About the app',
                    subtitle: 'Smart Lecture Hall · Version 1.0.0',
                    icon: Icons.info_outline_rounded,
                    onTap: () {},
                  ),
                ],
              ),

              // Simulated Footer text
              const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.info_outline_rounded,
                    size: 16,
                    color: AppColors.textHint,
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'SIMULATED · All readings and controls are for demonstration only.',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: AppColors.textHint,
                        height: 1.3,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
