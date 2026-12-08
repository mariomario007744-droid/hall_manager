import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:hall_manager/features/auth/data/models/user_model.dart';
import 'package:hall_manager/features/auth/domain/entities/user_role.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login({required String email, required String password});

  Future<UserModel> signUp({
    required String fullName,
    required String email,
    required String password,
    required UserRole role,
  });

  Future<void> sendPasswordReset(String email);

  Future<void> logout();

  Future<UserModel?> getCurrentUser();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  AuthRemoteDataSourceImpl(this._auth, this._firestore);

  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _users =>
      _firestore.collection('users');

  @override
  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    final credential = await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    return _fetchProfile(credential.user!.uid);
  }

  @override
  Future<UserModel> signUp({
    required String fullName,
    required String email,
    required String password,
    required UserRole role,
  }) async {
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    final user = credential.user!;

    final model = UserModel(
      uid: user.uid,
      fullName: fullName.trim(),
      email: email.trim(),
      role: role,
    );

    try {
      await user.updateDisplayName(model.fullName);
      await _users.doc(user.uid).set({
        ...model.toMap(),
        'createdAt': FieldValue.serverTimestamp(),
      });
    } catch (_) {
      await user.delete();
      rethrow;
    }
    return model;
  }

  @override
  Future<void> sendPasswordReset(String email) =>
      _auth.sendPasswordResetEmail(email: email.trim());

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