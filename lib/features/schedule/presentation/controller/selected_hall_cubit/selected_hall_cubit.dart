import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hall_manager/features/schedule/presentation/models/hall.dart';

class SelectedHallCubit extends Cubit<Hall> {
  SelectedHallCubit() : super(Hall.mock.first);

  void select(Hall hall) => emit(hall);
}