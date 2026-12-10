import 'package:dartz/dartz.dart';
import 'package:hall_manager/core/errors/overview_failure.dart';
import 'package:hall_manager/features/overview/domain/entities/control_mode.dart';
import 'package:hall_manager/features/overview/domain/entities/room_control.dart';
import 'package:hall_manager/features/overview/domain/entities/room_status.dart';

abstract class OverviewRepo {
  Stream<Either<OverviewFailure, RoomStatus>> watchStatus();

  Stream<Either<OverviewFailure, RoomControl>> watchControl();

  Future<Either<OverviewFailure, Unit>> setMode(ControlMode mode);

  Future<Either<OverviewFailure, Unit>> setLightLevel(int level);

  Future<Either<OverviewFailure, Unit>> setFanLevel(int level);
}