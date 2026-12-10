import 'package:firebase_database/firebase_database.dart';
import 'package:hall_manager/features/overview/data/models/room_control_model.dart';
import 'package:hall_manager/features/overview/data/models/room_status_model.dart';

abstract class OverviewRemoteDataSource {
  Stream<RoomStatusModel> watchStatus();

  Stream<RoomControlModel> watchControl();

  Future<void> setMode(String raw);

  Future<void> setLightLevel(int level);

  Future<void> setFanLevel(int level);
}

class OverviewRemoteDataSourceImpl implements OverviewRemoteDataSource {
  OverviewRemoteDataSourceImpl(this._db);

  final FirebaseDatabase _db;


  DatabaseReference get _status => _db.ref('status');
  DatabaseReference get _control => _db.ref('control');

  @override
  Stream<RoomStatusModel> watchStatus() => _status.onValue.map(
    (event) => RoomStatusModel.fromValue(event.snapshot.value),
  );

  @override
  Stream<RoomControlModel> watchControl() => _control.onValue.map(
    (event) => RoomControlModel.fromValue(event.snapshot.value),
  );

  @override
  Future<void> setMode(String raw) => _control.child('mode').set(raw);

  @override
  Future<void> setLightLevel(int level) => _control.child('light').set(level);

  @override
  Future<void> setFanLevel(int level) => _control.child('fan').set(level);
}