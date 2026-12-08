import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hall_manager/features/schedule/data/models/hall_model.dart';
import 'package:hall_manager/features/schedule/data/models/lecture_model.dart';

abstract class ScheduleRemoteDataSource {
  Future<List<HallModel>> getHalls();

  Future<List<LectureModel>> getLectures({
    required String hallId,
    required DateTime date,
  });

  Future<Set<DateTime>> getLectureDates({
    required String hallId,
    required DateTime from,
    required DateTime to,
  });
}

class ScheduleRemoteDataSourceImpl implements ScheduleRemoteDataSource {
  ScheduleRemoteDataSourceImpl(this._firestore);

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _halls =>
      _firestore.collection('halls');

  CollectionReference<Map<String, dynamic>> _lectures(String hallId) =>
      _halls.doc(hallId).collection('lectures');

  @override
  Future<List<HallModel>> getHalls() async {
    final snap = await _halls.where('isActive', isEqualTo: true).get();
    // الترتيب في الـ client عشان منحتاجش composite index
    return snap.docs.map((d) => HallModel.fromMap(d.id, d.data())).toList()
      ..sort((a, b) => a.name.compareTo(b.name));
  }

  @override
  Future<List<LectureModel>> getLectures({
    required String hallId,
    required DateTime date,
  }) async {
    final snap = await _lectures(
      hallId,
    ).where('date', isEqualTo: LectureModel.dateKey(date)).get();

    return snap.docs
        .map((d) => LectureModel.fromMap(d.id, hallId, d.data()))
        .toList()
      ..sort((a, b) => a.start.compareTo(b.start));
  }

  @override
  Future<Set<DateTime>> getLectureDates({
    required String hallId,
    required DateTime from,
    required DateTime to,
  }) async {
    final snap = await _lectures(hallId)
        .where('date', isGreaterThanOrEqualTo: LectureModel.dateKey(from))
        .where('date', isLessThanOrEqualTo: LectureModel.dateKey(to))
        .get();

    return {
      for (final d in snap.docs)
        LectureModel.parseDateKey(d.data()['date'] as String),
    };
  }
}