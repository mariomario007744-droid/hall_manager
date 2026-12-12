import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hall_manager/core/constants/device_levels.dart';
import 'package:hall_manager/core/errors/overview_failure.dart';
import 'package:hall_manager/features/devices/domain/entities/device_snapshot.dart';
import 'package:hall_manager/features/devices/domain/entities/live_device.dart';
import 'package:hall_manager/features/devices/domain/use_cases/watch_device_snapshot_use_case.dart';
import 'package:hall_manager/features/devices/presentation/controller/devices_cubit/devices_state.dart';
import 'package:hall_manager/features/overview/domain/entities/control_mode.dart';
import 'package:hall_manager/features/overview/domain/use_cases/overview_use_cases.dart';

class DevicesCubit extends Cubit<DevicesState> {
  DevicesCubit({
    required this._watch,
    required this._setMode,
    required this._setLight,
    required this._setFan,
  }) : super(const DevicesLoading()) {
    _listen();
  }

  final WatchDeviceSnapshotUseCase _watch;
  final SetControlModeUseCase _setMode;
  final SetLightLevelUseCase _setLight;
  final SetFanLevelUseCase _setFan;

  StreamSubscription<Either<OverviewFailure, DeviceSnapshot>>? _sub;

  int _lastLight = 1;
  int _lastFan = 1;

  void _listen() {
    _sub?.cancel();
    _sub = _watch().listen((result) {
      if (isClosed) return;
      result.fold((failure) => emit(DevicesError(failure)), (snapshot) {
        if (snapshot.lightLevel > DeviceLevels.off) {
          _lastLight = snapshot.lightLevel;
        }
        if (snapshot.fanLevel > DeviceLevels.off) {
          _lastFan = snapshot.fanLevel;
        }
        emit(DevicesLoaded(snapshot));
      });
    });
  }

  void retry() {
    emit(const DevicesLoading());
    _listen();
  }

  Future<void> toggleMode() {
    final current = state;
    if (current is! DevicesLoaded) return Future.value();
    return _setMode(
      current.canControl ? ControlMode.automatic : ControlMode.manual,
    ).then((_) {});
  }

  Future<void> toggle(LiveDevice device) {
    final current = state;
    if (current is! DevicesLoaded) return Future.value();

    final level = current.levelOf(device);
    final target = level > DeviceLevels.off
        ? DeviceLevels.off
        : _lastOf(device);
    return setLevel(device, target);
  }

  Future<void> setLevel(LiveDevice device, int level) async {
    final current = state;
    if (current is! DevicesLoaded || !current.canControl) return;

    final safe = level < DeviceLevels.off
        ? DeviceLevels.off
        : (level > DeviceLevels.max ? DeviceLevels.max : level);

    await switch (device) {
      LiveDevice.light => _setLight(safe),
      LiveDevice.fan => _setFan(safe),
    };
  }

  int _lastOf(LiveDevice device) => switch (device) {
    LiveDevice.light => _lastLight,
    LiveDevice.fan => _lastFan,
  };

  @override
  Future<void> close() async {
    await _sub?.cancel();
    return super.close();
  }
}
