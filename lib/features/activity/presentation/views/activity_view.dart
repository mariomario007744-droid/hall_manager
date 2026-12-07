import 'package:flutter/material.dart';
import 'package:hall_manager/core/theme/app_colors.dart';
import 'package:hall_manager/core/widgets/app_notification_button.dart';
import 'package:hall_manager/features/activity/presentation/views/report_problem_view.dart';
import 'package:hall_manager/features/activity/presentation/widgets/activity_filter.dart';
import 'package:hall_manager/features/activity/presentation/widgets/activity_item.dart';

class ActivityLogData {
  final String id;
  final String title;
  final String subtitle;
  final String time;
  final IconData icon;
  final String category; // 'Automation' or 'Manual'

  ActivityLogData({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.time,
    required this.icon,
    required this.category,
  });
}

class ActivityView extends StatefulWidget {
  const ActivityView({super.key});

  @override
  State<ActivityView> createState() => _ActivityViewState();
}

class _ActivityViewState extends State<ActivityView> {
  String _selectedFilter = 'All activity';

  final List<String> _filters = [
    'All activity',
    'Automation',
    'Manual',
  ];

  late List<ActivityLogData> _activities;

  @override
  void initState() {
    super.initState();
    _activities = [
      ActivityLogData(
        id: '1',
        title: 'Main lights adjusted',
        subtitle: 'Brightness set to 68%',
        time: '11:12',
        icon: Icons.lightbulb_outline_rounded,
        category: 'Manual',
      ),
      ActivityLogData(
        id: '2',
        title: 'Ventilation activated',
        subtitle: 'Occupancy reached 18 people',
        time: '11:10',
        icon: Icons.cyclone_rounded,
        category: 'Automation',
      ),
      ActivityLogData(
        id: '3',
        title: 'Lecture started',
        subtitle: 'Data Structures · Hall A-204',
        time: '11:00',
        icon: Icons.calendar_today_rounded,
        category: 'Automation',
      ),
      ActivityLogData(
        id: '4',
        title: 'Dynamic mode enabled',
        subtitle: 'Sensor-based automation is active',
        time: '10:55',
        icon: Icons.bolt_rounded,
        category: 'Automation',
      ),
      ActivityLogData(
        id: '5',
        title: 'Door secured',
        subtitle: 'Door lock set to locked',
        time: '10:45',
        icon: Icons.lock_outline_rounded,
        category: 'Automation',
      ),
      ActivityLogData(
        id: '6',
        title: 'Lecture completed',
        subtitle: 'Introduction to Computing',
        time: '10:30',
        icon: Icons.check_circle_outline_rounded,
        category: 'Automation',
      ),
    ];
  }

  List<ActivityLogData> get _filteredActivities {
    if (_selectedFilter == 'All activity') return _activities;
    return _activities.where((a) => a.category == _selectedFilter).toList();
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
                        'Activity',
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

              // Banner / Status Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFFF0EDFF),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.show_chart_rounded,
                      size: 28,
                      color: AppColors.primary,
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Everything is up to date',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Latest simulated room activity',
                            style: TextStyle(
                              fontSize: 13,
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

              const SizedBox(height: 20),

              // Filter Pills
              Row(
                children: _filters.map((filter) {
                  final isSelected = filter == _selectedFilter;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ActivityFilterPill(
                      title: filter,
                      isSelected: isSelected,
                      onTap: () {
                        setState(() {
                          _selectedFilter = filter;
                        });
                      },
                    ),
                  );
                }).toList(),
              ),

              const SizedBox(height: 24),

              // "Today" Section Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Today',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      setState(() {
                        _activities.clear();
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Activity log cleared'),
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    },
                    borderRadius: BorderRadius.circular(8),
                    child: const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                      child: Text(
                        'Clear log',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Activity Log List Container
              Container(
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.border, width: 1),
                ),
                child: _filteredActivities.isEmpty
                    ? const Padding(
                        padding: EdgeInsets.all(32),
                        child: Center(
                          child: Text(
                            'No activity logs found.',
                            style: TextStyle(
                              fontSize: 14,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ),
                      )
                    : Column(
                        mainAxisSize: MainAxisSize.min,
                        children: List.generate(
                          _filteredActivities.length,
                          (index) {
                            final item = _filteredActivities[index];
                            final isLast =
                                index == _filteredActivities.length - 1;
                            return ActivityItem(
                              title: item.title,
                              subtitle: item.subtitle,
                              time: item.time,
                              icon: item.icon,
                              showDivider: !isLast,
                            );
                          },
                        ),
                      ),
              ),

              const SizedBox(height: 20),

              // Report a Problem Entry Card
              Container(
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.border, width: 1),
                ),
                child: InkWell(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const ReportProblemView(),
                      ),
                    );
                  },
                  borderRadius: BorderRadius.circular(18),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFF0F3),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Center(
                            child: Icon(
                              Icons.warning_amber_rounded,
                              size: 22,
                              color: AppColors.error,
                            ),
                          ),
                        ),
                        const SizedBox(width: 14),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Report a problem',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              SizedBox(height: 2),
                              Text(
                                'Tell support team about an issue in the hall',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Icon(
                          Icons.chevron_right_rounded,
                          color: AppColors.textHint,
                          size: 20,
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Footer Note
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
                      'This log records simulated actions, not verified hardware events.',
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
