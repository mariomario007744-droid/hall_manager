import 'package:flutter/material.dart';
import 'package:hall_manager/core/theme/app_colors.dart';
import 'package:hall_manager/core/widgets/app_notification_button.dart';
import 'package:hall_manager/features/activity/presentation/views/smart_automation_view.dart';
import 'package:hall_manager/features/devices/presentation/views/room_selection_view.dart';
import 'package:hall_manager/features/settings/presentation/views/account_support_view.dart';
import 'package:hall_manager/features/settings/presentation/views/help_support_view.dart';
import 'package:hall_manager/features/settings/presentation/views/profile_view.dart';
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
  String _selectedLanguage = 'English';
  String _operatingMode = 'Dynamic';
  String _connectionType = 'Simulated';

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
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Column(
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
                  Row(
                    children: [
                      InkWell(
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => const ProfileView(),
                            ),
                          );
                        },
                        borderRadius: BorderRadius.circular(20),
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.surface,
                            border: Border.all(
                              color: AppColors.border,
                              width: 1,
                            ),
                          ),
                          child: const Center(
                            child: Icon(
                              Icons.person_outline_rounded,
                              color: AppColors.primary,
                              size: 22,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      const AppNotificationButton(),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // Profile Card
              Container(
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.border, width: 1),
                ),
                child: SettingsTile(
                  title: 'Profile',
                  subtitle: 'Dr. Sara Abohashish · Instructor',
                  icon: Icons.person_outline_rounded,
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const ProfileView()),
                    );
                  },
                ),
              ),

              const SizedBox(height: 16),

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

              // Account & Automation Section
              SettingsSection(
                title: 'Account & Automation',
                children: [
                  SettingsTile(
                    title: 'Account & Permissions',
                    subtitle: 'Manage access and credentials',
                    icon: Icons.shield_outlined,
                    showDivider: true,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const AccountSupportView(),
                        ),
                      );
                    },
                  ),
                  SettingsTile(
                    title: 'Smart Automation',
                    subtitle: '2 active rules for climate and lighting',
                    icon: Icons.bolt_rounded,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const SmartAutomationView(),
                        ),
                      );
                    },
                  ),
                ],
              ),

              // General Section
              SettingsSection(
                title: 'General',
                children: [
                  SettingsTile(
                    title: 'Language',
                    icon: Icons.translate_rounded,
                    valueText: _selectedLanguage,
                    showDivider: true,
                    onTap: _showLanguageDialog,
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
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            v
                                ? 'Notifications enabled'
                                : 'Notifications disabled',
                          ),
                          behavior: SnackBarBehavior.floating,
                          duration: const Duration(seconds: 2),
                        ),
                      );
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
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            v
                                ? 'Dark appearance enabled'
                                : 'Light appearance enabled',
                          ),
                          behavior: SnackBarBehavior.floating,
                          duration: const Duration(seconds: 2),
                        ),
                      );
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
                    valueText: _operatingMode,
                    showDivider: true,
                    onTap: _showOperatingModeDialog,
                  ),
                  SettingsTile(
                    title: 'Connection',
                    subtitle: _connectionType == 'Simulated'
                        ? 'No hardware interface connected'
                        : 'Hardware connected (MQTT)',
                    icon: Icons.wifi_off_rounded,
                    valueText: _connectionType,
                    showDivider: true,
                    onTap: _showConnectionDialog,
                  ),
                  SettingsTile(
                    title: 'Reset simulation',
                    subtitle: 'Restore default room settings',
                    icon: Icons.rotate_left_rounded,
                    onTap: _showResetSimulationDialog,
                  ),
                ],
              ),

              // Support Section
              SettingsSection(
                title: 'Support',
                children: [
                  SettingsTile(
                    title: 'Help & support',
                    subtitle: 'FAQs, app guide and contact',
                    icon: Icons.help_outline_rounded,
                    showDivider: true,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const HelpSupportView(),
                        ),
                      );
                    },
                  ),
                  SettingsTile(
                    title: 'About the app',
                    subtitle: 'Smart Lecture Hall · Version 1.0.0',
                    icon: Icons.info_outline_rounded,
                    onTap: _showAboutDialog,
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

  void _showLanguageDialog() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Select Language',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(
                Icons.language_rounded,
                color: AppColors.primary,
              ),
              title: const Text('English'),
              trailing: _selectedLanguage == 'English'
                  ? const Icon(
                      Icons.check_circle_rounded,
                      color: AppColors.primary,
                    )
                  : null,
              onTap: () {
                setState(() => _selectedLanguage = 'English');
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.language_rounded,
                color: AppColors.primary,
              ),
              title: const Text('العربية (Arabic)'),
              trailing: _selectedLanguage == 'Arabic'
                  ? const Icon(
                      Icons.check_circle_rounded,
                      color: AppColors.primary,
                    )
                  : null,
              onTap: () {
                setState(() => _selectedLanguage = 'Arabic');
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showOperatingModeDialog() {
    final modes = ['Dynamic', 'Eco', 'Scheduled', 'Manual'];
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Operating Mode',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 16),
            ...modes.map(
              (m) => ListTile(
                leading: const Icon(
                  Icons.tune_rounded,
                  color: AppColors.primary,
                ),
                title: Text(m),
                trailing: _operatingMode == m
                    ? const Icon(
                        Icons.check_circle_rounded,
                        color: AppColors.primary,
                      )
                    : null,
                onTap: () {
                  setState(() => _operatingMode = m);
                  Navigator.pop(context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showConnectionDialog() {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Connection Mode'),
        content: Text(
          'Current connection mode is $_connectionType. Would you like to switch mode?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _connectionType = _connectionType == 'Simulated'
                    ? 'Hardware'
                    : 'Simulated';
              });
              Navigator.pop(dialogContext);
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
            child: Text(
              _connectionType == 'Simulated'
                  ? 'Switch to Hardware'
                  : 'Switch to Simulated',
            ),
          ),
        ],
      ),
    );
  }

  void _showResetSimulationDialog() {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Reset Simulation'),
        content: const Text(
          'Are you sure you want to reset all simulated room readings to defaults?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
            onPressed: () {
              Navigator.pop(dialogContext);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Simulation reset to defaults'),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            child: const Text('Reset'),
          ),
        ],
      ),
    );
  }

  void _showAboutDialog() {
    showAboutDialog(
      context: context,
      applicationName: 'Smart Lecture Hall',
      applicationVersion: '1.0.0',
      applicationIcon: const Icon(
        Icons.domain_rounded,
        size: 48,
        color: AppColors.primary,
      ),
      children: const [
        Text(
          'Smart Lecture Hall automation and monitoring system for managing hall climate, lighting, and lectures.',
        ),
      ],
    );
  }
}
