import 'package:material_ui/material_ui.dart';
import 'package:hall_manager/core/theme/app_colors.dart';
import 'package:hall_manager/features/devices/presentation/widgets/sub_header.dart';
import 'package:hall_manager/features/settings/presentation/views/edit_profile_view.dart';
import 'package:hall_manager/features/settings/presentation/widgets/profile_header.dart';
import 'package:hall_manager/features/settings/presentation/widgets/settings_section.dart';
import 'package:hall_manager/features/settings/presentation/widgets/settings_tile.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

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
              const SubHeader(
                title: 'Profile',
              ),

              const SizedBox(height: 20),

              // Profile Header Banner Card
              const ProfileHeader(
                name: 'Dr. Sara Abohashish',
                role: 'Instructor',
              ),

              const SizedBox(height: 24),

              // Contact information Section
              const SettingsSection(
                title: 'Contact information',
                children: [
                  SettingsTile(
                    title: 'Email',
                    subtitle: 'Sara Abohashish@university.edu',
                    icon: Icons.mail_outline_rounded,
                    showDivider: true,
                  ),
                  SettingsTile(
                    title: 'Phone',
                    subtitle: '+20 100 555 0124',
                    icon: Icons.phone_outlined,
                    showDivider: true,
                  ),
                  SettingsTile(
                    title: 'User role',
                    subtitle: 'Instructor',
                    icon: Icons.shield_outlined,
                  ),
                ],
              ),

              // Account Section
              SettingsSection(
                title: 'Account',
                children: [
                  SettingsTile(
                    title: 'Edit profile',
                    subtitle: 'Update your name and contact information',
                    icon: Icons.person_outline_rounded,
                    showDivider: true,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const EditProfileView(),
                        ),
                      );
                    },
                  ),
                  SettingsTile(
                    title: 'Change password',
                    subtitle: 'Manage your account security',
                    icon: Icons.lock_outline_rounded,
                    showDivider: true,
                    onTap: () {},
                  ),
                  SettingsTile(
                    title: 'Log out',
                    icon: Icons.logout_rounded,
                    iconBgColor: const Color(0xFFFFF0F3),
                    iconColor: AppColors.error,
                    titleColor: AppColors.error,
                    onTap: () {
                      _showLogoutDialog(context);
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

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Text('Log out'),
        content: const Text('Are you sure you want to log out of your account?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
              minimumSize: const Size(100, 44),
            ),
            onPressed: () {
              Navigator.of(dialogContext).pop();
              Navigator.of(context).pop();
            },
            child: const Text('Log out'),
          ),
        ],
      ),
    );
  }
}
