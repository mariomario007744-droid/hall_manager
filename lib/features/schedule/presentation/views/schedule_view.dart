import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hall_manager/core/di/injection_container.dart';
import 'package:hall_manager/core/l10n/l10n_x.dart';
import 'package:hall_manager/core/widgets/screen_header.dart';
import 'package:hall_manager/features/schedule/domain/use_cases/get_halls_use_case.dart';
import 'package:hall_manager/features/schedule/domain/use_cases/get_lecture_dates_use_case.dart';
import 'package:hall_manager/features/schedule/domain/use_cases/get_lectures_use_case.dart';
import 'package:hall_manager/features/schedule/presentation/controller/hall_selection_cubit/hall_selection_cubit.dart';
import 'package:hall_manager/features/schedule/presentation/controller/lecture_dates_cubit/lecture_dates_cubit.dart';
import 'package:hall_manager/features/schedule/presentation/controller/lectures_cubit/lectures_cubit.dart';
import 'package:hall_manager/features/schedule/presentation/controller/selected_date_cubit/selected_date_cubit.dart';
import 'package:hall_manager/features/schedule/presentation/widgets/hall_dropdown.dart';
import 'package:hall_manager/features/schedule/presentation/widgets/lectures_section.dart';
import 'package:hall_manager/features/schedule/presentation/widgets/month_header.dart';
import 'package:hall_manager/features/schedule/presentation/widgets/week_day_strip.dart';

class ScheduleView extends StatelessWidget {
  const ScheduleView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) =>
              HallSelectionCubit(getIt<GetHallsUseCase>())..load(),
        ),
        BlocProvider(create: (_) => SelectedDateCubit()),
        BlocProvider(
          create: (context) => LecturesCubit(
            getLectures: getIt<GetLecturesUseCase>(),
            hallCubit: context.read<HallSelectionCubit>(),
            dateCubit: context.read<SelectedDateCubit>(),
          ),
        ),
        BlocProvider(
          create: (context) => LectureDatesCubit(
            getDates: getIt<GetLectureDatesUseCase>(),
            hallCubit: context.read<HallSelectionCubit>(),
            dateCubit: context.read<SelectedDateCubit>(),
          ),
        ),
      ],
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ScreenHeader(
                title: context.l10n.navSchedule,
                onNotificationsTap: () {},
              ),
              const SizedBox(height: 20),
              const HallDropdown(),
              const SizedBox(height: 20),
              const MonthHeader(),
              const SizedBox(height: 16),
              const WeekDayStrip(),
              const SizedBox(height: 20),
              const LecturesSection(),
            ],
          ),
        ),
      ),
    );
  }
}
