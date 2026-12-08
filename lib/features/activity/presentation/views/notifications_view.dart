import 'package:material_ui/material_ui.dart';
import 'package:hall_manager/core/theme/app_colors.dart';

class LectureNotificationModel {
  final String id;
  final String title;
  final String room;
  final String timeRange;
  final String remainingTimeText;
  final bool isNextUp;
  final bool isCompleted;

  LectureNotificationModel({
    required this.id,
    required this.title,
    required this.room,
    required this.timeRange,
    required this.remainingTimeText,
    this.isNextUp = false,
    this.isCompleted = false,
  });
}

class SystemAlertModel {
  final String id;
  final String title;
  final String timeAgo;
  final IconData icon;

  SystemAlertModel({
    required this.id,
    required this.title,
    required this.timeAgo,
    required this.icon,
  });
}

void showNotificationsSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.background,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (context) => const NotificationsSheetContent(),
  );
}

class NotificationsSheetContent extends StatelessWidget {
  const NotificationsSheetContent({super.key});

  @override
  Widget build(BuildContext context) {
    final List<LectureNotificationModel> lectures = [
      LectureNotificationModel(
        id: '1',
        title: 'Data Structures',
        room: 'Hall A-204 · Floor 2',
        timeRange: '11:00 AM - 01:00 PM',
        remainingTimeText: 'Starts in 25 mins',
        isNextUp: true,
      ),
      LectureNotificationModel(
        id: '2',
        title: 'Computer Architecture',
        room: 'Hall B-101 · Floor 1',
        timeRange: '02:30 PM - 04:30 PM',
        remainingTimeText: 'Starts in 3 hrs 55 mins',
      ),
      LectureNotificationModel(
        id: '3',
        title: 'Introduction to Computing',
        room: 'Hall A-204 · Floor 2',
        timeRange: '08:30 AM - 10:30 AM',
        remainingTimeText: 'Completed',
        isCompleted: true,
      ),
    ];

    final List<SystemAlertModel> alerts = [
      SystemAlertModel(
        id: '1',
        title:
            'Hall A-204 preset active: Temperature set to 22°C for your upcoming lecture.',
        timeAgo: '15 mins ago',
        icon: Icons.thermostat_rounded,
      ),
      SystemAlertModel(
        id: '2',
        title: 'Projector and audio system online and ready in Hall A-204.',
        timeAgo: '30 mins ago',
        icon: Icons.tv_rounded,
      ),
    ];

    return DraggableScrollableSheet(
      initialChildSize: 0.85,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      expand: false,
      builder: (context, scrollController) {
        return Container(
          decoration: const BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            children: [
              const SizedBox(height: 12),
              // Drag handle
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
              const SizedBox(height: 16),
              // Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF0EDFF),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.notifications_active_rounded,
                          color: AppColors.primary,
                          size: 24,
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Today's Lectures & Notifications",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'Dr. Sara Abohashish · Instructor',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(
                        Icons.close_rounded,
                        color: AppColors.textHint,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Divider(height: 1, color: AppColors.border),
              ),
              // Content list
              Expanded(
                child: ListView(
                  controller: scrollController,
                  padding: const EdgeInsets.all(20),
                  children: [
                    // Section Title: Lectures Today
                    const Row(
                      children: [
                        Icon(
                          Icons.school_rounded,
                          size: 18,
                          color: AppColors.primary,
                        ),
                        SizedBox(width: 8),
                        Text(
                          "Today's Lecture Schedule",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // Lecture Cards
                    ...lectures.map((lecture) => _buildLectureCard(lecture)),

                    const SizedBox(height: 24),

                    // Section Title: System Alerts
                    const Row(
                      children: [
                        Icon(
                          Icons.bolt_rounded,
                          size: 18,
                          color: AppColors.primary,
                        ),
                        SizedBox(width: 8),
                        Text(
                          "Automated Room Prep & Alerts",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // Alert Container
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: AppColors.border, width: 1),
                      ),
                      child: Column(
                        children: List.generate(alerts.length, (index) {
                          final alert = alerts[index];
                          final isLast = index == alerts.length - 1;
                          return Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(16),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFF0EDFF),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Icon(
                                        alert.icon,
                                        size: 18,
                                        color: AppColors.primary,
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            alert.title,
                                            style: const TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.w500,
                                              color: AppColors.textPrimary,
                                              height: 1.3,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            alert.timeAgo,
                                            style: const TextStyle(
                                              fontSize: 11,
                                              color: AppColors.textHint,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              if (!isLast)
                                const Divider(height: 1, color: AppColors.border),
                            ],
                          );
                        }),
                      ),
                    ),

                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildLectureCard(LectureNotificationModel lecture) {
    Color cardBg = AppColors.surface;
    Color borderColor = AppColors.border;

    if (lecture.isNextUp) {
      cardBg = const Color(0xFFFAF9FF);
      borderColor = AppColors.primaryBorder;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: borderColor, width: lecture.isNextUp ? 1.5 : 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      lecture.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(
                          Icons.location_on_outlined,
                          size: 14,
                          color: AppColors.textSecondary,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          lecture.room,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Countdown / Status Badge
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: lecture.isCompleted
                      ? AppColors.successBg
                      : lecture.isNextUp
                          ? const Color(0xFFF0EDFF)
                          : AppColors.subtle,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: lecture.isCompleted
                        ? AppColors.successAccent.withValues(alpha: 0.4)
                        : lecture.isNextUp
                            ? AppColors.primaryBorder
                            : AppColors.border,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      lecture.isCompleted
                          ? Icons.check_circle_rounded
                          : Icons.timer_outlined,
                      size: 13,
                      color: lecture.isCompleted
                          ? AppColors.success
                          : lecture.isNextUp
                              ? AppColors.primary
                              : AppColors.textSecondary,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      lecture.remainingTimeText,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: lecture.isCompleted
                            ? AppColors.success
                            : lecture.isNextUp
                                ? AppColors.primary
                                : AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),
          const Divider(height: 1, color: AppColors.border),
          const SizedBox(height: 10),

          Row(
            children: [
              const Icon(
                Icons.access_time_rounded,
                size: 14,
                color: AppColors.textHint,
              ),
              const SizedBox(width: 6),
              Text(
                lecture.timeRange,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textHint,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
