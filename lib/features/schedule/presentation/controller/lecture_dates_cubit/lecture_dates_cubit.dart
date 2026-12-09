import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hall_manager/core/utils/schedule_dates.dart';
import 'package:hall_manager/features/schedule/domain/use_cases/get_lecture_dates_use_case.dart';
import 'package:hall_manager/features/schedule/presentation/controller/hall_selection_cubit/hall_selection_cubit.dart';
import 'package:hall_manager/features/schedule/presentation/controller/hall_selection_cubit/hall_selection_state.dart';
import 'package:hall_manager/features/schedule/presentation/controller/selected_date_cubit/selected_date_cubit.dart';

class LectureDatesCubit extends Cubit<Set<DateTime>> {
  LectureDatesCubit({
    required GetLectureDatesUseCase getDates,
    required HallSelectionCubit hallCubit,
    required SelectedDateCubit dateCubit,
  }) : _getDates = getDates,
       _hallCubit = hallCubit,
       _dateCubit = dateCubit,
       super(const <DateTime>{}) {
    _hallSub = hallCubit.stream.listen((_) => reload());
    _dateSub = dateCubit.stream.listen((_) => reload());
    reload();
  }

  final GetLectureDatesUseCase _getDates;
  final HallSelectionCubit _hallCubit;
  final SelectedDateCubit _dateCubit;
  late final StreamSubscription<HallSelectionState> _hallSub;
  late final StreamSubscription<DateTime> _dateSub;
  int _requestId = 0;

  Future<void> reload() async {
    final hall = _hallCubit.selectedHall;
    if (hall == null) return;

    final requestId = ++_requestId;
    final selected = _dateCubit.state;

    final result = await _getDates(
      hallId: hall.id,
      from: ScheduleDates.weekStart(selected),
      to: ScheduleDates.weekEnd(selected),
    );
    if (isClosed || requestId != _requestId) return;

    result.fold(
      (_) => emit(const <DateTime>{}),
      (dates) => emit(dates),
    );
  }

  @override
  Future<void> close() async {
    await _hallSub.cancel();
    await _dateSub.cancel();
    return super.close();
  }
}