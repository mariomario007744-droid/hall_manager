import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SelectedDateCubit extends Cubit<DateTime> {
  SelectedDateCubit() : super(DateUtils.dateOnly(DateTime.now()));

  void select(DateTime date) => emit(DateUtils.dateOnly(date));

  void nextWeek() => emit(DateUtils.addDaysToDate(state, 7));

  void previousWeek() => emit(DateUtils.addDaysToDate(state, -7));
}