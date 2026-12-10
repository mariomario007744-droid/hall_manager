import 'package:hall_manager/features/overview/domain/entities/room_status.dart';

class RoomStatusModel extends RoomStatus {
  const RoomStatusModel({
    required super.temperature,
    required super.students,
    required super.lightLevel,
    required super.fanLevel,
  });

  factory RoomStatusModel.fromValue(Object? value) {
    if (value is! Map) throw const FormatException('status node is missing');
    final map = Map<String, dynamic>.from(value);

    return RoomStatusModel(
      temperature: (map['temperature'] as num?)?.toDouble() ?? 0,
      students: (map['students'] as num?)?.toInt() ?? 0,
      lightLevel: (map['light'] as num?)?.toInt() ?? 0,
      fanLevel: (map['fan'] as num?)?.toInt() ?? 0,
    );
  }
}