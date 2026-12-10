import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hall_manager/features/schedule/domain/use_cases/get_lectures_use_case.dart';
import 'package:hall_manager/features/schedule/presentation/controller/hall_selection_cubit/hall_selection_cubit.dart';
import 'package:hall_manager/features/schedule/presentation/controller/hall_selection_cubit/hall_selection_state.dart';
import 'package:hall_manager/features/schedule/presentation/controller/lectures_cubit/lectures_state.dart';
import 'package:hall_manager/features/schedule/presentation/controller/selected_date_cubit/selected_date_cubit.dart';

class LecturesCubit extends Cubit<LecturesState> {
  LecturesCubit({
    required GetLecturesUseCase getLectures,
    required HallSelectionCubit hallCubit,
    required SelectedDateCubit dateCubit,
  }) : _getLectures = getLectures,
       _hallCubit = hallCubit,
       _dateCubit = dateCubit,
       super(const LecturesLoading()) {
    _hallSub = hallCubit.stream.listen((_) => reload());
    _dateSub = dateCubit.stream.listen((_) => reload());
    reload();
  }

  final GetLecturesUseCase _getLectures;
  final HallSelectionCubit _hallCubit;
  final SelectedDateCubit _dateCubit;
  late final StreamSubscription<HallSelectionState> _hallSub;
  late final StreamSubscription<DateTime> _dateSub;
  int _requestId = 0;

  Future<void> reload() async {
    final hall = _hallCubit.selectedHall;
    if (hall == null) return; // القاعات لسه بتتحمل

    final requestId = ++_requestId;
    emit(const LecturesLoading());

    final result = await _getLectures(hallId: hall.id, date: _dateCubit.state);
    if (isClosed || requestId != _requestId) return;

    result.fold(
      (failure) => emit(LecturesError(failure)),
      (lectures) => emit(LecturesLoaded(lectures)),
    );
  }

  @override
  Future<void> close() async {
    await _hallSub.cancel();
    await _dateSub.cancel();
    return super.close();
  }
}
