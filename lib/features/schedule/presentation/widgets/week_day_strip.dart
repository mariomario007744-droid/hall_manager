import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hall_manager/features/schedule/presentation/controller/selected_date_cubit/selected_date_cubit.dart';
import 'package:hall_manager/features/schedule/presentation/widgets/day_chip.dart';

class WeekDayStrip extends StatelessWidget {
  const WeekDayStrip({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SelectedDateCubit, DateTime>(
      builder: (context, selected) {
        final monday = DateUtils.addDaysToDate(
          selected,
          -(selected.weekday - 1),
        );

        return Row(
          children: [
            for (var i = 0; i < 7; i++) ...[
              if (i > 0) const SizedBox(width: 6),
              Expanded(
                child: Builder(
                  builder: (context) {
                    final day = DateUtils.addDaysToDate(monday, i);
                    return DayChip(
                      date: day,
                      selected: DateUtils.isSameDay(day, selected),
                      hasLectures: day.weekday <= DateTime.friday,
                      onTap: () =>
                          context.read<SelectedDateCubit>().select(day),
                    );
                  },
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}
