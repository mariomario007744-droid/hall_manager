import 'package:material_ui/material_ui.dart';
import 'package:hall_manager/core/theme/app_colors.dart';
import 'package:hall_manager/features/devices/presentation/widgets/sub_header.dart';
import 'package:hall_manager/features/settings/presentation/widgets/settings_section.dart';

class GuideStepItemData {
  final String title;
  final String subtitle;
  final IconData icon;

  GuideStepItemData({
    required this.title,
    required this.subtitle,
    required this.icon,
  });
}

class AppGuideView extends StatelessWidget {
  const AppGuideView({super.key});

  @override
  Widget build(BuildContext context) {
    final List<GuideStepItemData> steps = [
      GuideStepItemData(
        title: 'Choose a hall',
        subtitle: 'Switch between rooms from Devices or Settings.',
        icon: Icons.home_outlined,
      ),
      GuideStepItemData(
        title: 'Schedule a lecture',
        subtitle: 'Pick a hall and a free time, then save.',
        icon: Icons.calendar_today_outlined,
      ),
      GuideStepItemData(
        title: 'Manage room devices',
        subtitle: 'View device status, available controls and history.',
        icon: Icons.tv_rounded,
      ),
      GuideStepItemData(
        title: 'Use operating modes',
        subtitle:
            'Fixed follows set controls. Dynamic responds to sensor rules.',
        icon: Icons.bolt_rounded,
      ),
      GuideStepItemData(
        title: 'Review notifications',
        subtitle: 'See lecture reminders, schedule changes and room alerts.',
        icon: Icons.notifications_none_rounded,
      ),
    ];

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
                title: 'App guide',
              ),

              const SizedBox(height: 12),

              const Text(
                'A quick guide to the main parts of Smart Lecture Hall.',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: AppColors.textSecondary,
                ),
              ),

              const SizedBox(height: 24),

              // Guide Steps Section
              SettingsSection(
                margin: EdgeInsets.zero,
                children: List.generate(steps.length, (index) {
                  final step = steps[index];
                  final isLast = index == steps.length - 1;
                  return Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: const Color(0xFFF0EDFF),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Center(
                                child: Icon(
                                  step.icon,
                                  size: 20,
                                  color: AppColors.primary,
                                ),
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    step.title,
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    step.subtitle,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.textSecondary,
                                      height: 1.3,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (!isLast)
                        const Padding(
                          padding: EdgeInsets.only(left: 70, right: 16),
                          child: Divider(height: 1, color: AppColors.border),
                        ),
                    ],
                  );
                }),
              ),

              const SizedBox(height: 24),

              // Info Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFF0EDFF),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.help_outline_rounded,
                      color: AppColors.primary,
                      size: 20,
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Controls are simulated',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'No physical hardware is connected in this app.',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
