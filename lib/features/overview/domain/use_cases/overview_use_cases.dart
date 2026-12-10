import 'package:dartz/dartz.dart';
import 'package:hall_manager/core/errors/overview_failure.dart';
import 'package:hall_manager/features/overview/domain/entities/control_mode.dart';
import 'package:hall_manager/features/overview/domain/entities/room_control.dart';
import 'package:hall_manager/features/overview/domain/entities/room_status.dart';
import 'package:hall_manager/features/overview/domain/repos/overview_repo.dart';

class WatchRoomStatusUseCase {
  WatchRoomStatusUseCase(this._repo);
  final OverviewRepo _repo;

  Stream<Either<OverviewFailure, RoomStatus>> call() => _repo.watchStatus();
}

class WatchRoomControlUseCase {
  WatchRoomControlUseCase(this._repo);
  final OverviewRepo _repo;

  Stream<Either<OverviewFailure, RoomControl>> call() => _repo.watchControl();
}

class SetControlModeUseCase {
  SetControlModeUseCase(this._repo);
  final OverviewRepo _repo;

  Future<Either<OverviewFailure, Unit>> call(ControlMode mode) =>
      _repo.setMode(mode);
}

class SetLightLevelUseCase {
  SetLightLevelUseCase(this._repo);
  final OverviewRepo _repo;

  Future<Either<OverviewFailure, Unit>> call(int level) =>
      _repo.setLightLevel(level);
}

class SetFanLevelUseCase {
  SetFanLevelUseCase(this._repo);
  final OverviewRepo _repo;

  Future<Either<OverviewFailure, Unit>> call(int level) =>
      _repo.setFanLevel(level);
}