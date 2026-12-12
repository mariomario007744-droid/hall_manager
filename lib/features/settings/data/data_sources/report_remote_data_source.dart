import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

abstract class ReportRemoteDataSource {
  Future<void> submit(String message);
}

class ReportRemoteDataSourceImpl implements ReportRemoteDataSource {
  ReportRemoteDataSourceImpl(this._firestore, this._auth);

  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;

  @override
  Future<void> submit(String message) async {
    final user = _auth.currentUser;
    if (user == null) {
      throw FirebaseAuthException(code: 'unauthenticated');
    }

    await _firestore.collection('reports').add({
      'uid': user.uid,
      'email': user.email ?? '',
      'message': message,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }
}