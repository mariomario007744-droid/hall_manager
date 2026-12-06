import 'package:equatable/equatable.dart';

abstract class HallState extends Equatable {
  const HallState({
    required this.title,
    required this.subtitle,
    required this.hint,
  });
  final String title;
  final String subtitle;
  final String hint;
  @override
  List<Object?> get props => [];
}

final class HallFixedMode extends HallState {
  const HallFixedMode({required super.title, required super.subtitle, required super.hint});

}

final class HallDynamicMode extends HallState {
  const HallDynamicMode({required super.title, required super.subtitle, required super.hint});
}
