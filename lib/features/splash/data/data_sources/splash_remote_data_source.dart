import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:hall_manager/core/utils/models/user_model.dart';

abstract class SplashRemoteDataSource {

  Future<void> logout();

  Future<UserModel?> getCurrentUser();
}

class SplashRemoteDataSourceImpl implements SplashRemoteDataSource {
  SplashRemoteDataSourceImpl(this._auth, this._firestore);

  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _users =>
      _firestore.collection('users');

  @override
  Future<void> logout() => _auth.signOut();

  @override
  Future<UserModel?> getCurrentUser() async {
    final user = _auth.currentUser;
    if (user == null) return null;
    return _fetchProfile(user.uid);
  }

  Future<UserModel> _fetchProfile(String uid) async {
    final doc = await _users.doc(uid).get();
    final data = doc.data();
    if (data == null) {
      await _auth.signOut();
      throw const _ProfileMissing();
    }
    return UserModel.fromMap(uid, data);
  }
}

class _ProfileMissing implements Exception {
  const _ProfileMissing();
}