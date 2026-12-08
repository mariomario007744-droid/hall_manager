import 'dart:async';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hall_manager/features/schedule/presentation/controller/selected_date_cubit/selected_date_cubit.dart';
import 'package:hall_manager/features/schedule/presentation/controller/selected_hall_cubit/selected_hall_cubit.dart';
import 'package:hall_manager/features/schedule/presentation/models/lecture.dart';
import 'package:hall_manager/features/schedule/presentation/models/lecture_status.dart';

class LecturesCubit extends Cubit<List<Lecture>> {
  LecturesCubit({
    required SelectedHallCubit hallCubit,
    required SelectedDateCubit dateCubit,
  }) : _hallCubit = hallCubit,
       _dateCubit = dateCubit,
       super(const []) {
    _hallSub = hallCubit.stream.listen((_) => _load());
    _dateSub = dateCubit.stream.listen((_) => _load());
    _load();
  }

  final SelectedHallCubit _hallCubit;
  final SelectedDateCubit _dateCubit;
  late final StreamSubscription<dynamic> _hallSub;
  late final StreamSubscription<dynamic> _dateSub;

  void _load() {
    final hall = _hallCubit.state;
    final date = _dateCubit.state;

    if (date.weekday > DateTime.friday) {
      emit(const []);
      return;
    }

    emit([
      Lecture(
        id: '1',
        title: 'Introduction to Computing',
        instructor: 'Dr. Sarah Ahmed',
        hallName: hall.name,
        studentsCount: 32,
        start: const TimeOfDay(hour: 9, minute: 0),
        end: const TimeOfDay(hour: 10, minute: 30),
        status: LectureStatus.completed,
      ),
      Lecture(
        id: '2',
        title: 'Data Structures',
        instructor: 'Dr. Omar Hassan',
        hallName: hall.name,
        studentsCount: 18,
        start: const TimeOfDay(hour: 11, minute: 0),
        end: const TimeOfDay(hour: 12, minute: 30),
        status: LectureStatus.inProgress,
      ),
      Lecture(
        id: '3',
        title: 'Computer Networks',
        instructor: 'Dr. Lina Ali',
        hallName: hall.name,
        studentsCount: 28,
        start: const TimeOfDay(hour: 14, minute: 0),
        end: const TimeOfDay(hour: 15, minute: 30),
        status: LectureStatus.upcoming,
      ),
    ]);
  }

  void addSaved(Lecture lecture) => emit([...state, lecture]);

  @override
  Future<void> close() {
    _hallSub.cancel();
    _dateSub.cancel();
    return super.close();
  }
}