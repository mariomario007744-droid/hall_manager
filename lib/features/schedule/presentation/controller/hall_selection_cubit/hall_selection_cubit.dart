import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hall_manager/features/schedule/domain/entities/hall.dart';
import 'package:hall_manager/features/schedule/domain/use_cases/get_halls_use_case.dart';
import 'package:hall_manager/features/schedule/presentation/controller/hall_selection_cubit/hall_selection_state.dart';



class HallSelectionCubit extends Cubit<HallSelectionState> {
  HallSelectionCubit(this._getHalls) : super(const HallSelectionLoading());

  final GetHallsUseCase _getHalls;

  Hall? get selectedHall => switch (state) {
    HallSelectionLoaded(:final selected) => selected,
    _ => null,
  };

  Future<void> load() async {
    emit(const HallSelectionLoading());
    final result = await _getHalls();
    if (isClosed) return;

    result.fold(
      (failure) => emit(HallSelectionError(failure)),
      (halls) => emit(
        HallSelectionLoaded(
          halls: halls,
          selected: halls.isEmpty ? null : halls.first,
        ),
      ),
    );
  }

  void select(Hall hall) {
    final current = state;
    if (current is HallSelectionLoaded) {
      emit(HallSelectionLoaded(halls: current.halls, selected: hall));
    }
  }
}