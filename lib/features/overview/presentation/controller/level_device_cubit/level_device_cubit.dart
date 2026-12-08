import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hall_manager/features/overview/presentation/models/level_device_state.dart';

abstract class LevelDeviceCubit extends Cubit<LevelDeviceState> {
  LevelDeviceCubit(super.initial);

  void toggle() => emit(state.copyWith(isOn: !state.isOn));

  void setLevel(int level) {
    if (!state.isOn) return;
    if (level < 1 || level > LevelDeviceState.maxLevel) return;
    emit(state.copyWith(level: level));
  }
}