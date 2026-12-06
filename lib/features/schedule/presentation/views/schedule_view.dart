import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hall_manager/core/l10n/l10n_x.dart';
import 'package:hall_manager/core/widgets/screen_header.dart';
import 'package:hall_manager/features/schedule/presentation/controller/lectures_cubit/lectures_cubit.dart';
import 'package:hall_manager/features/schedule/presentation/controller/saved_banner_cubit/saved_banner_cubit.dart';
import 'package:hall_manager/features/schedule/presentation/controller/selected_date_cubit/selected_date_cubit.dart';
import 'package:hall_manager/features/schedule/presentation/controller/selected_hall_cubit/selected_hall_cubit.dart';
import 'package:hall_manager/features/schedule/presentation/widgets/add_lecture_button.dart';
import 'package:hall_manager/features/schedule/presentation/widgets/hall_dropdown.dart';
import 'package:hall_manager/features/schedule/presentation/widgets/lecture_saved_banner.dart';
import 'package:hall_manager/features/schedule/presentation/widgets/lectures_section.dart';
import 'package:hall_manager/features/schedule/presentation/widgets/month_header.dart';
import 'package:hall_manager/features/schedule/presentation/widgets/week_day_strip.dart';

class ScheduleView extends StatelessWidget {
  const ScheduleView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => SelectedHallCubit()),
        BlocProvider(create: (_) => SelectedDateCubit()),
        BlocProvider(create: (_) => SavedBannerCubit()),
        BlocProvider(
          create: (context) => LecturesCubit(
            hallCubit: context.read<SelectedHallCubit>(),
            dateCubit: context.read<SelectedDateCubit>(),
          ),
        )
      ],
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ScreenHeader(title: context.l10n.navSchedule),
              const SizedBox(height: 20),
              const HallDropdown(),
              const SizedBox(height: 20),
              const MonthHeader(),
              const SizedBox(height: 16),
              const WeekDayStrip(),
              const SizedBox(height: 20),
              const LectureSavedBanner(),
              const LecturesSection(),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}