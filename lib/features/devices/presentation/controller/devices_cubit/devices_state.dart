import 'package:hall_manager/core/errors/overview_failure.dart';
import 'package:hall_manager/features/devices/domain/entities/device_snapshot.dart';
import 'package:hall_manager/features/devices/domain/entities/live_device.dart';
import 'package:hall_manager/features/overview/domain/entities/control_mode.dart';

sealed class DevicesState {
  const DevicesState();
}

final class DevicesLoading extends DevicesState {
  const DevicesLoading();
}

final class DevicesLoaded extends DevicesState {
  const DevicesLoaded(this.snapshot);

  final DeviceSnapshot snapshot;

  ControlMode get mode => snapshot.mode;
  bool get canControl => snapshot.canControl;
  int levelOf(LiveDevice device) => snapshot.levelOf(device);
}

final class DevicesError extends DevicesState {
  const DevicesError(this.failure);

  final OverviewFailure failure;
}