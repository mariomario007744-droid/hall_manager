import 'package:material_ui/material_ui.dart';
import 'package:hall_manager/core/theme/app_colors.dart';
import 'package:hall_manager/features/activity/presentation/views/edit_automation_view.dart';
import 'package:hall_manager/features/devices/presentation/widgets/sub_header.dart';
import 'package:hall_manager/features/settings/presentation/widgets/settings_section.dart';

class AutomationRuleItemData {
  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  bool isEnabled;

  AutomationRuleItemData({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    this.isEnabled = true,
  });
}

class SmartAutomationView extends StatefulWidget {
  const SmartAutomationView({super.key});

  @override
  State<SmartAutomationView> createState() => _SmartAutomationViewState();
}

class _SmartAutomationViewState extends State<SmartAutomationView> {
  late final List<AutomationRuleItemData> _rules;

  @override
  void initState() {
    super.initState();
    _rules = [
      AutomationRuleItemData(
        id: '1',
        title: 'Lights on when occupied',
        subtitle: 'Presence detected → Main lights ON',
        icon: Icons.graphic_eq_rounded,
        isEnabled: true,
      ),
      AutomationRuleItemData(
        id: '2',
        title: 'Cool when above 26°C',
        subtitle: 'Temperature above 26°C → AC ON',
        icon: Icons.thermostat_outlined,
        isEnabled: true,
      ),
      AutomationRuleItemData(
        id: '3',
        title: 'Lights off when vacant',
        subtitle: 'No presence for 10 min → Main lights OFF',
        icon: Icons.access_time_rounded,
        isEnabled: false,
      ),
    ];
  }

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
                title: 'Smart automation',
              ),

              const SizedBox(height: 20),

              // Banner Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFFF0EDFF),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.bolt_rounded,
                      size: 24,
                      color: AppColors.primary,
                    ),
                    SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Dynamic mode is active',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Automation adjusts supported devices in Hall A-204 using room sensors.',
                            style: TextStyle(
                              fontSize: 13,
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

              const SizedBox(height: 24),

              // Rules Section Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Rules',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const EditAutomationView(),
                        ),
                      );
                    },
                    child: const Text(
                      '+ Add rule',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Rules Card Container
              SettingsSection(
                margin: EdgeInsets.zero,
                children: List.generate(_rules.length, (index) {
                  final rule = _rules[index];
                  final isLast = index == _rules.length - 1;
                  return Column(
                    children: [
                      InkWell(
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => EditAutomationView(
                                initialRuleName: rule.title,
                              ),
                            ),
                          );
                        },
                        child: Padding(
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
                                    rule.icon,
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
                                      rule.title,
                                      style: const TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.textPrimary,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      rule.subtitle,
                                      style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                        color: AppColors.textSecondary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 8),
                              Transform.scale(
                                scale: 0.85,
                                child: Switch(
                                  value: rule.isEnabled,
                                  onChanged: (val) {
                                    setState(() {
                                      rule.isEnabled = val;
                                    });
                                  },
                                  activeThumbColor: Colors.white,
                                  activeTrackColor: AppColors.primary,
                                  inactiveThumbColor: Colors.white,
                                  inactiveTrackColor: AppColors.disabled,
                                ),
                              ),
                            ],
                          ),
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
                      Icons.shield_outlined,
                      color: AppColors.primary,
                      size: 20,
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Admin access',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'Instructors can view rules. Only admins can create or edit them.',
                            style: TextStyle(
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

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
