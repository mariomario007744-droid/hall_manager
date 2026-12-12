import 'package:hall_manager/features/devices/domain/entities/live_device.dart';
import 'package:hall_manager/features/overview/domain/entities/control_mode.dart';
import 'package:hall_manager/features/overview/domain/entities/room_control.dart';
import 'package:hall_manager/features/overview/domain/entities/room_status.dart';

class DeviceSnapshot {
  const DeviceSnapshot({
    required this.mode,
    required this.lightLevel,
    required this.fanLevel,
  });

  final ControlMode mode;
  final int lightLevel;
  final int fanLevel;

  bool get canControl => mode == ControlMode.manual;

  int levelOf(LiveDevice device) => switch (device) {
    LiveDevice.light => lightLevel,
    LiveDevice.fan => fanLevel,
  };

  factory DeviceSnapshot.from({
    required RoomControl control,
    required RoomStatus status,
  }) {
    final manual = control.mode == ControlMode.manual;
    return DeviceSnapshot(
      mode: control.mode,
      lightLevel: manual ? control.lightLevel : status.lightLevel,
      fanLevel: manual ? control.fanLevel : status.fanLevel,
    );
  }
}