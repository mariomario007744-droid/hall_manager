import 'package:flutter/material.dart';
import 'package:hall_manager/core/l10n/l10n_x.dart';
import 'package:hall_manager/core/theme/theme_x.dart';
import 'package:hall_manager/core/utils/text_style.dart';
import 'package:hall_manager/features/schedule/domain/entities/lecture.dart';
import 'package:hall_manager/features/schedule/domain/entities/lecture_status.dart';
import 'package:intl/intl.dart';

class LectureCard extends StatelessWidget {
  const LectureCard({
    super.key,
    required this.lecture,
    required this.hallName,
  });

  final Lecture lecture;
  final String hallName;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final timeFmt = DateFormat.Hm('en');
    final now = DateTime.now();
    final status = lecture.statusAt(now);
    final isActive = status == LectureStatus.inProgress;

    final (statusLabel, statusColor) = switch (status) {
      LectureStatus.completed => (l10n.statusCompleted, context.extra.textHint),
      LectureStatus.inProgress => (
        l10n.statusInProgress,
        context.extra.success,
      ),
      LectureStatus.upcoming => (l10n.statusUpcoming, context.extra.textHint),
    };

    final students = lecture.studentsCount;
    final meta = students == null
        ? hallName
        : '$hallName · ${l10n.studentsCount(students)}';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isActive
            ? context.colors.primaryContainer
            : context.colors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isActive ? context.extra.primaryBorder : context.colors.outline,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(

                '${timeFmt.format(lecture.start)} – ${timeFmt.format(lecture.end)}',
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
