import 'package:material_ui/material_ui.dart';
import 'package:hall_manager/core/theme/app_colors.dart';
import 'package:hall_manager/core/widgets/app_notification_button.dart';
import 'package:hall_manager/features/activity/presentation/views/smart_automation_view.dart';
import 'package:hall_manager/features/devices/presentation/views/room_selection_view.dart';
import 'package:hall_manager/features/settings/presentation/views/help_support_view.dart';
import 'package:hall_manager/features/settings/presentation/views/profile_view.dart';
import 'package:hall_manager/features/settings/presentation/widgets/settings_section.dart';
import 'package:hall_manager/features/settings/presentation/widgets/settings_tile.dart';

class AccountSupportView extends StatelessWidget {
  const AccountSupportView({super.key});

  @override
  Widget build(BuildContext context) {
    final canPop = Navigator.of(context).canPop();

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
                  Row(
                    children: [
                      if (canPop) ...[
                        InkWell(
                          onTap: () => Navigator.of(context).pop(),
                          borderRadius: BorderRadius.circular(20),
                          child: Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white,
                              border: Border.all(
                                color: AppColors.border,
                                width: 1,
                              ),
                            ),
                            child: const Center(
                              child: Icon(
                                Icons.chevron_left_rounded,
                                color: AppColors.primary,
                                size: 24,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 14),
                      ],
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
                    ],
                  ),
                  const AppNotificationButton(),
                ],
              ),

              const SizedBox(height: 24),

              // Account Section
              SettingsSection(
                title: 'Account',
                children: [
                  SettingsTile(
                    title: 'Profile',
                    subtitle: 'Dr. Sara Abohashish· Instructor',
                    icon: Icons.person_outline_rounded,
                    showDivider: true,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const ProfileView(),
                        ),
                      );
                    },
                  ),
                  SettingsTile(
                    title: 'Permissions',
                    subtitle: 'Admin and Instructor access',
                    icon: Icons.shield_outlined,
                    onTap: () {},
                  ),
                ],
              ),

              // Room & system Section
              SettingsSection(
                title: 'Room & system',
                children: [
                  SettingsTile(
                    title: 'Room selection',
                    subtitle: 'Hall A-204',
                    icon: Icons.home_outlined,
                    showDivider: true,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const RoomSelectionView(),
                        ),
                      );
                    },
                  ),
                  SettingsTile(
                    title: 'Smart automation',
                    subtitle: '2 active rules',
                    icon: Icons.bolt_rounded,
                    showDivider: true,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const SmartAutomationView(),
                        ),
                      );
                    },
                  ),
                  SettingsTile(
                    title: 'Notifications',
                    subtitle: 'Room alerts and lecture reminders',
                    icon: Icons.notifications_none_rounded,
                    onTap: () {},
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
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const HelpSupportView(),
                        ),
                      );
                    },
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
