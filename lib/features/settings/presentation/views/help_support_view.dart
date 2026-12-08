import 'package:material_ui/material_ui.dart';
import 'package:hall_manager/core/theme/app_colors.dart';
import 'package:hall_manager/features/activity/presentation/views/app_guide_view.dart';
import 'package:hall_manager/features/activity/presentation/views/report_problem_view.dart';
import 'package:hall_manager/features/devices/presentation/widgets/sub_header.dart';
import 'package:hall_manager/features/settings/presentation/widgets/faq_item.dart';
import 'package:hall_manager/features/settings/presentation/widgets/settings_section.dart';
import 'package:hall_manager/features/settings/presentation/widgets/settings_tile.dart';

class HelpSupportView extends StatelessWidget {
  const HelpSupportView({super.key});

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
                title: 'Help & support',
              ),

              const SizedBox(height: 12),

              const Text(
                'Find answers or get help with Smart Lecture Hall.',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: AppColors.textSecondary,
                ),
              ),

              const SizedBox(height: 24),

              // Frequently asked questions Section
              const SettingsSection(
                title: 'Frequently asked questions',
                children: [
                  FaqItem(
                    question: 'How do I switch lecture halls?',
                    answer:
                        'Open Room selection from Devices or Settings, pick an available hall, and confirm your choice.',
                    isInitiallyExpanded: true,
                    showDivider: true,
                  ),
                  FaqItem(
                    question: 'What is Dynamic mode?',
                    answer:
                        'Dynamic mode automatically adjusts room temperature, lighting, and ventilation based on current occupancy and scheduled lectures.',
                    showDivider: true,
                  ),
                  FaqItem(
                    question: 'Why is a device offline?',
                    answer:
                        'A device may appear offline due to network connection issues, power loss, or maintenance mode. Try resetting the simulation or contacting support.',
                  ),
                ],
              ),

              // Get more help Section
              SettingsSection(
                title: 'Get more help',
                children: [
                  SettingsTile(
                    title: 'App guide',
                    subtitle: 'Learn how to use the app',
                    icon: Icons.menu_book_outlined,
                    showDivider: true,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const AppGuideView(),
                        ),
                      );
                    },
                  ),
                  SettingsTile(
                    title: 'Contact support',
                    subtitle: 'support@university.edu',
                    icon: Icons.mail_outline_rounded,
                    showDivider: true,
                    onTap: () => _showContactSupportSheet(context),
                  ),
                  SettingsTile(
                    title: 'Report a problem',
                    subtitle: 'Send details to the support team',
                    icon: Icons.warning_amber_rounded,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const ReportProblemView(),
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

  void _showContactSupportSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.border,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Contact Support',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Reach out to our technical support team for assistance.',
              style: TextStyle(fontSize: 14, color: AppColors.textSecondary),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF0EDFF),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Row(
                children: [
                  Icon(Icons.mail_outline_rounded, color: AppColors.primary),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Support Email',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        Text(
                          'support@university.edu',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Support email copied to clipboard'),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text('Copy support email'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
