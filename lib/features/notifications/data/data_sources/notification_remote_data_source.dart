import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:hall_manager/features/notifications/data/models/notification_model.dart';

abstract class NotificationRemoteDataSource {
  Stream<List<NotificationModel>> watchFeed();
  Stream<Set<String>> watchReadIds();
  Future<void> markRead(String id);
  Future<void> markAllRead(List<String> ids);
}

class NotificationRemoteDataSourceImpl implements NotificationRemoteDataSource {
  NotificationRemoteDataSourceImpl(this._firestore, this._auth);

  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;

  String get _uid {
    final uid = _auth.currentUser?.uid;
    if (uid == null) {
      throw FirebaseException(plugin: 'auth', code: 'unauthenticated');
    }
    return uid;
  }

  CollectionReference<Map<String, dynamic>> get _reads =>
      _firestore.collection('users').doc(_uid).collection('reads');

  @override
  Stream<List<NotificationModel>> watchFeed() => _firestore
      .collection('notifications')
      .orderBy('createdAt', descending: true)
      .limit(50)
      .snapshots()
      .map(
        (snap) => snap.docs
            .map((d) => NotificationModel.fromMap(d.id, d.data()))
            .toList(),
      );

  @override
  Stream<Set<String>> watchReadIds() =>
      _reads.snapshots().map((snap) => snap.docs.map((d) => d.id).toSet());

  @override
  Future<void> markRead(String id) =>
      _reads.doc(id).set({'readAt': FieldValue.serverTimestamp()});

  @override
  Future<void> markAllRead(List<String> ids) async {
    if (ids.isEmpty) return;
    final batch = _firestore.batch();
    for (final id in ids) {
      batch.set(_reads.doc(id), {'readAt': FieldValue.serverTimestamp()});
    }
    await batch.commit();
  }
}