import 'package:hall_manager/features/overview/domain/entities/control_mode.dart';

class RoomControl {
  final ControlMode mode;
  final int lightLevel;
  final int fanLevel;

  const RoomControl({
    required this.mode,
    required this.lightLevel,
    required this.fanLevel,
  });
}