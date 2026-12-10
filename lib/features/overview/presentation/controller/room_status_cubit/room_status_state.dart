import 'package:hall_manager/core/errors/overview_failure.dart';
import 'package:hall_manager/features/overview/domain/entities/room_status.dart';

sealed class RoomStatusState {
  const RoomStatusState();
}

final class RoomStatusLoading extends RoomStatusState {
  const RoomStatusLoading();
}

final class RoomStatusLoaded extends RoomStatusState {
  const RoomStatusLoaded(this.status);

  final RoomStatus status;
}

final class RoomStatusError extends RoomStatusState {
  const RoomStatusError(this.failure);

  final OverviewFailure failure;
}