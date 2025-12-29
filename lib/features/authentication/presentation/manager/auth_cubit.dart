import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());

  final _auth = FirebaseAuth.instance;
  final _firestore = FirebaseFirestore.instance;

  Future<void> login({
    required String email,
    required String password,
  }) async {
    emit(AuthLoading());
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      final uid = credential.user!.uid;
      final doc = await _firestore.collection('users').doc(uid).get();

      final role = doc.data()?['role'] ?? 'user';
      emit(AuthSuccess(role));
    } catch (e) {
      emit(AuthError('E-posta veya şifre hatalı'));
    }
  }

  Future<void> signup({
    required String name,
    required String email,
    required String department,
    required String password,
  }) async {
    emit(AuthLoading());
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final uid = credential.user!.uid;

      await _firestore.collection('users').doc(uid).set({
        'uid': uid,
        'name': name,
        'email': email,
        'department': department,
        'role': 'user',
        'createdAt': FieldValue.serverTimestamp(),
      });

      emit(AuthSuccess('signup_success'));
    } catch (e) {
      emit(AuthError('فشل إنشاء الحساب'));
    }
  }
}
