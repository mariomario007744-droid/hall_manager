import 'package:flutter/material.dart';
import 'package:hall_manager/core/l10n/l10n_x.dart';
import 'package:hall_manager/core/theme/theme_x.dart';
import 'package:hall_manager/core/utils/text_style.dart';
import 'package:hall_manager/features/schedule/presentation/models/lecture.dart';
import 'package:hall_manager/features/schedule/presentation/models/lecture_status.dart';

class LectureCard extends StatelessWidget {
  const LectureCard({super.key, required this.lecture});

  final Lecture lecture;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final status = lecture.status;

    final (bg, border) = switch (status) {
      LectureStatus.inProgress => (
        context.colors.primaryContainer,
        context.extra.primaryBorder,
      ),
      LectureStatus.added => (
        context.colors.surface,
        context.colors.primary.withValues(alpha: 0.35),
      ),
      _ => (context.colors.surface, context.colors.outline),
    };

    final (statusLabel, statusColor) = switch (status) {
      LectureStatus.completed => (l10n.statusCompleted, context.extra.textHint),
      LectureStatus.inProgress => (
        l10n.statusInProgress,
        context.extra.success,
      ),
      LectureStatus.upcoming => (l10n.statusUpcoming, context.extra.textHint),
      LectureStatus.added => (l10n.statusNew, context.colors.primary),
    };

    final students = lecture.studentsCount;
    final meta = students == null
        ? lecture.hallName
        : '${lecture.hallName} · ${l10n.studentsCount(students)}';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                lecture.timeRange,
                style: Styles.fontSize12.copyWith(
                  color: context.colors.primary,
                ),
              ),
              const Spacer(),
              Text(
                statusLabel,
                style: Styles.fontSize10.copyWith(
                  fontSize: 11,
                  color: statusColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            lecture.title,
            style: Styles.fontSize14.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: context.colors.onSurface,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            lecture.instructor,
            style: Styles.fontSize12.copyWith(
              fontWeight: FontWeight.w400,
              color: context.extra.textHint,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            meta,
            style: Styles.fontSize12.copyWith(
              fontWeight: FontWeight.w400,
              color: context.extra.textHint,
            ),
          ),
        ],
      ),
    );
  }
}
