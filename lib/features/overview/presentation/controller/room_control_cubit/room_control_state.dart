import 'package:hall_manager/core/errors/overview_failure.dart';
import 'package:hall_manager/features/overview/domain/entities/room_control.dart';

sealed class RoomControlState {
  const RoomControlState();
}

final class RoomControlLoading extends RoomControlState {
  const RoomControlLoading();
}

final class RoomControlLoaded extends RoomControlState {
  const RoomControlLoaded(this.control, {this.writeFailure});

  final RoomControl control;

  final OverviewFailure? writeFailure;
}

final class RoomControlError extends RoomControlState {
  const RoomControlError(this.failure);

  final OverviewFailure failure;
}