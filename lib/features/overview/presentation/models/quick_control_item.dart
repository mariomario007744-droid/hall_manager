// models/quick_control_item.dart
import 'package:material_ui/material_ui.dart';

class QuickControlItem {
  final String id;
  final IconData icon;
  final String title;
  final String subtitle;
  final bool isOn;

  const QuickControlItem({
    required this.id,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.isOn,
  });

  QuickControlItem copyWith({bool? isOn}) => QuickControlItem(
    id: id,
    icon: icon,
    title: title,
    subtitle: subtitle,
    isOn: isOn ?? this.isOn,
  );
}