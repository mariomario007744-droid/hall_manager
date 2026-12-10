import 'dart:async';
import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hall_manager/core/errors/overview_failure.dart';
import 'package:hall_manager/features/overview/domain/entities/control_mode.dart';
import 'package:hall_manager/features/overview/domain/entities/device_levels.dart';
import 'package:hall_manager/features/overview/domain/entities/room_control.dart';
import 'package:hall_manager/features/overview/domain/use_cases/overview_use_cases.dart';
import 'package:hall_manager/features/overview/presentation/controller/room_control_cubit/room_control_state.dart';


class RoomControlCubit extends Cubit<RoomControlState> {
  RoomControlCubit({
    required WatchRoomControlUseCase watch,
    required SetControlModeUseCase setMode,
    required SetLightLevelUseCase setLight,
    required SetFanLevelUseCase setFan,
  }) : _watch = watch,
       _setMode = setMode,
       _setLight = setLight,
       _setFan = setFan,
       super(const RoomControlLoading()) {
    _listen();
  }

  final WatchRoomControlUseCase _watch;
  final SetControlModeUseCase _setMode;
  final SetLightLevelUseCase _setLight;
  final SetFanLevelUseCase _setFan;

  StreamSubscription<Either<OverviewFailure, RoomControl>>? _sub;

  int _lastLight = 1;
  int _lastFan = 1;

  RoomControl? get _control => switch (state) {
    RoomControlLoaded(:final control) => control,
    _ => null,
  };

  bool get _canWrite => _control?.mode == ControlMode.manual;

  void _listen() {
    _sub?.cancel();
    _sub = _watch().listen(
      (result) => result.fold(
        (failure) => emit(RoomControlError(failure)),
        (control) => emit(RoomControlLoaded(control)),
      ),
    );
  }

  void retry() {
    emit(const RoomControlLoading());
    _listen();
  }

  Future<void> setMode(ControlMode mode) => _write(() => _setMode(mode));

  Future<void> setLight(int level) async {
    if (!_canWrite) return;
    final safe = level.clamp(DeviceLevels.off, DeviceLevels.max);
    await _write(() => _setLight(safe));
  }

  Future<void> setFan(int level) async {
    if (!_canWrite) return;
    final safe = level.clamp(DeviceLevels.off, DeviceLevels.max);
    await _write(() => _setFan(safe));
  }

  Future<void> toggleLight() {
    final current = _control?.lightLevel ?? DeviceLevels.off;
    if (current > DeviceLevels.off) _lastLight = current;
    return setLight(current > DeviceLevels.off ? DeviceLevels.off : _lastLight);
  }

  Future<void> toggleFan() {
    final current = _control?.fanLevel ?? DeviceLevels.off;
    if (current > DeviceLevels.off) _lastFan = current;
    return setFan(current > DeviceLevels.off ? DeviceLevels.off : _lastFan);
  }

  Future<void> _write(
    Future<Either<OverviewFailure, Unit>> Function() action,
  ) async {
    final result = await action();
    if (isClosed) return;

    result.fold((failure) {
      final current = state;
      if (current is RoomControlLoaded) {
        emit(RoomControlLoaded(current.control, writeFailure: failure));
      }
    }, (_) {});
  }

  @override
  Future<void> close() async {
    await _sub?.cancel();
    return super.close();
  }
}