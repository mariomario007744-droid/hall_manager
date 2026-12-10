import 'package:hall_manager/features/overview/domain/entities/control_mode.dart';
import 'package:hall_manager/features/overview/domain/entities/room_control.dart';

class RoomControlModel extends RoomControl {
  const RoomControlModel({
    required super.mode,
    required super.lightLevel,
    required super.fanLevel,
  });

  factory RoomControlModel.fromValue(Object? value) {
    if (value is! Map) throw const FormatException('control node is missing');
    final map = Map<String, dynamic>.from(value);

    return RoomControlModel(
      mode: _modeFromRaw(map['mode'] as String?),
      lightLevel: (map['light'] as num?)?.toInt() ?? 0,
      fanLevel: (map['fan'] as num?)?.toInt() ?? 0,
    );
  }

  static ControlMode _modeFromRaw(String? raw) =>
      raw == 'm' ? ControlMode.manual : ControlMode.automatic;

  static String modeToRaw(ControlMode mode) =>
      mode == ControlMode.manual ? 'm' : 'a';
}