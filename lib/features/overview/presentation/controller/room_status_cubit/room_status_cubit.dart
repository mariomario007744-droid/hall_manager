import 'dart:async';
import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hall_manager/core/errors/overview_failure.dart';
import 'package:hall_manager/features/overview/domain/entities/room_status.dart';
import 'package:hall_manager/features/overview/domain/use_cases/overview_use_cases.dart';
import 'package:hall_manager/features/overview/presentation/controller/room_status_cubit/room_status_state.dart';



class RoomStatusCubit extends Cubit<RoomStatusState> {
  RoomStatusCubit(this._watch) : super(const RoomStatusLoading()) {
    _listen();
  }

  final WatchRoomStatusUseCase _watch;
  StreamSubscription<Either<OverviewFailure, RoomStatus>>? _sub;

  void _listen() {
    _sub?.cancel();
    _sub = _watch().listen(
      (result) => result.fold(
        (failure) => emit(RoomStatusError(failure)),
        (status) => emit(RoomStatusLoaded(status)),
      ),
    );
  }

  void retry() {
    emit(const RoomStatusLoading());
    _listen();
  }

  @override
  Future<void> close() async {
    await _sub?.cancel();
    return super.close();
  }
}