import 'package:dartz/dartz.dart';
import 'package:hall_manager/core/errors/overview_failure.dart';
import 'package:hall_manager/features/devices/domain/entities/device_snapshot.dart';
import 'package:hall_manager/features/overview/domain/use_cases/overview_use_cases.dart';
import 'package:rxdart/rxdart.dart';

class WatchDeviceSnapshotUseCase {
  WatchDeviceSnapshotUseCase(this._control, this._status);

  final WatchRoomControlUseCase _control;
  final WatchRoomStatusUseCase _status;

  Stream<Either<OverviewFailure, DeviceSnapshot>> call() {
    return Rx.combineLatest2(
      _control(),
      _status(),
      (control, status) => control.flatMap(
        (c) => status.map((s) => DeviceSnapshot.from(control: c, status: s)),
      ),
    );
  }
}