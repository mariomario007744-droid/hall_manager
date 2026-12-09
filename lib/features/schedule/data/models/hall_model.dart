import 'package:hall_manager/features/schedule/domain/entities/hall.dart';

class HallModel extends Hall {
  const HallModel({required super.id, required super.name});

  factory HallModel.fromMap(String id, Map<String, dynamic> map) =>
      HallModel(id: id, name: map['name'] as String? ?? id);
}