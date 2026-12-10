import 'dart:async';
import 'package:dartz/dartz.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:hall_manager/core/errors/overview_failure.dart';
import 'package:hall_manager/features/overview/data/data_sources/overview_remote_data_source.dart';
import 'package:hall_manager/features/overview/data/models/room_control_model.dart';
import 'package:hall_manager/features/overview/domain/entities/control_mode.dart';
import 'package:hall_manager/features/overview/domain/entities/room_control.dart';
import 'package:hall_manager/features/overview/domain/entities/room_status.dart';
import 'package:hall_manager/features/overview/domain/repos/overview_repo.dart';

class OverviewRepoImpl implements OverviewRepo {
  OverviewRepoImpl(this._remote);

  final OverviewRemoteDataSource _remote;

  @override
  Stream<Either<OverviewFailure, RoomStatus>> watchStatus() =>
      _guardStream<RoomStatus>(_remote.watchStatus());

  @override
  Stream<Either<OverviewFailure, RoomControl>> watchControl() =>
      _guardStream<RoomControl>(_remote.watchControl());

  @override
  Future<Either<OverviewFailure, Unit>> setMode(ControlMode mode) =>
      _guard(() => _remote.setMode(RoomControlModel.modeToRaw(mode)));

  @override
  Future<Either<OverviewFailure, Unit>> setLightLevel(int level) =>
      _guard(() => _remote.setLightLevel(level));

  @override
  Future<Either<OverviewFailure, Unit>> setFanLevel(int level) =>
      _guard(() => _remote.setFanLevel(level));

Stream<Either<OverviewFailure, T>> _guardStream<T>(Stream<T> source) async* {
  try {
    await for (final data in source) {
      yield Right(data);
    }
  } catch (error) {
    yield Left(_toFailure(error));
  }
}

  Future<Either<OverviewFailure, Unit>> _guard(
    Future<void> Function() action,
  ) async {
    try {
      await action();
      return const Right(unit);
    } on Object catch (e) {
      return Left(_toFailure(e));
    }
  }

  OverviewFailure _toFailure(Object error) {
      debugPrint('//////////////////////////////[Overview] error: $error');
    return switch (error) {
    FirebaseException(:final code) => OverviewFailure.fromCode(code),
    FormatException() => const OverviewFailure(OverviewErrorType.invalidData),
    _ => const OverviewFailure(OverviewErrorType.unknown),
  };
  }
}