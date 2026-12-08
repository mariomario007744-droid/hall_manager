import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hall_manager/core/l10n/l10n_x.dart';
import 'package:hall_manager/core/widgets/section_heading.dart';
import 'package:hall_manager/features/schedule/presentation/controller/lectures_cubit/lectures_cubit.dart';
import 'package:hall_manager/features/schedule/presentation/controller/selected_date_cubit/selected_date_cubit.dart';
import 'package:hall_manager/features/schedule/presentation/models/lecture.dart';
import 'package:hall_manager/features/schedule/presentation/widgets/empty_lectures.dart';
import 'package:hall_manager/features/schedule/presentation/widgets/lecture_card.dart';

class LecturesSection extends StatelessWidget {
  const LecturesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isToday = context.select(
      (SelectedDateCubit c) => DateUtils.isSameDay(c.state, DateTime.now()),
    );

    return BlocBuilder<LecturesCubit, List<Lecture>>(
      builder: (context, lectures) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionHeading(
              title: isToday ? l10n.todaysLectures : l10n.lectures,
              actionLabel: l10n.lecturesCount(lectures.length),
            ),
            const SizedBox(height: 14),
            if (lectures.isEmpty)
              const EmptyLectures()
            else
              for (final lecture in lectures) ...[
                LectureCard(lecture: lecture),
                const SizedBox(height: 12),
              ],
          ],
        );
      },
    );
  }
}