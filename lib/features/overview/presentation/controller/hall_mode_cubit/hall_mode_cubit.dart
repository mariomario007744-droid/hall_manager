import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hall_manager/features/overview/domain/entities/control_mode.dart';
import 'package:hall_manager/features/overview/presentation/controller/hall_mode_cubit/hall_mode_state.dart';
import 'package:hall_manager/features/overview/presentation/controller/room_control_cubit/room_control_cubit.dart';
import 'package:hall_manager/features/overview/presentation/controller/room_control_cubit/room_control_state.dart';

class HallModeCubit extends Cubit<HallModeState> {
  HallModeCubit(this._control) : super(_fromControl(_control.state)) {
    _sub = _control.stream.listen((s) => emit(_fromControl(s)));
  }

  final RoomControlCubit _control;
  late final StreamSubscription<RoomControlState> _sub;

  static HallModeState _fromControl(RoomControlState state) => switch (state) {
    RoomControlLoaded(:final control) =>
      control.mode == ControlMode.automatic
          ? const HallFixedMode()
          : const HallDynamicMode(),
    _ => const HallModeLoading(),
  };

  Future<void> selectFixed() => _control.setMode(ControlMode.automatic);

  Future<void> selectDynamic() => _control.setMode(ControlMode.manual);

  @override
  Future<void> close() async {
    await _sub.cancel();
    return super.close();
  }
}