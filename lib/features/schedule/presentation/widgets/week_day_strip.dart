import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hall_manager/core/utils/schedule_dates.dart';
import 'package:hall_manager/features/schedule/presentation/controller/lecture_dates_cubit/lecture_dates_cubit.dart';
import 'package:hall_manager/features/schedule/presentation/controller/selected_date_cubit/selected_date_cubit.dart';
import 'package:hall_manager/features/schedule/presentation/widgets/day_chip.dart';

class WeekDayStrip extends StatelessWidget {
  const WeekDayStrip({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SelectedDateCubit, DateTime>(
      builder: (context, selected) {
        final monday = ScheduleDates.weekStart(selected);
        final lectureDates = context.watch<LectureDatesCubit>().state;

        return Row(
          children: [
            for (var i = 0; i < 7; i++) ...[
              if (i > 0) const SizedBox(width: 6),
              Expanded(
                child: _chip(
                  context,
                  day: DateUtils.addDaysToDate(monday, i),
                  selected: selected,
                  lectureDates: lectureDates,
                ),
              ),
            ],
          ],
        );
      },
    );
  }

  Widget _chip(
    BuildContext context, {
    required DateTime day,
    required DateTime selected,
    required Set<DateTime> lectureDates,
  }) {
    return DayChip(
      date: day,
      selected: DateUtils.isSameDay(day, selected),
      hasLectures: lectureDates.any((d) => DateUtils.isSameDay(d, day)),
      onTap: () => context.read<SelectedDateCubit>().select(day),
    );
  }
}
