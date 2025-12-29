import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'user_state.dart';

class UserCubit extends Cubit<UserState> {
  UserCubit() : super(UserInitial());

  final _auth = FirebaseAuth.instance;
  final _firestore = FirebaseFirestore.instance;

  Future<void> loadUserData() async {
    try {
      emit(UserLoading());

      final uid = _auth.currentUser?.uid;
      if (uid == null) {
        emit(const UserError('User not logged in'));
        return;
      }

      final doc =
          await _firestore.collection('users').doc(uid).get();

      if (!doc.exists) {
        emit(const UserError('User data not found'));
        return;
      }

      final data = doc.data()!;

      emit(
        UserLoaded(
          name: data['name'] ?? '',
          email: data['email'] ?? '',
          department: data['department'] ?? '',
          role: data['role'] ?? 'user',
        ),
      );
    } catch (e) {
      emit(UserError(e.toString()));
    }
  }
}
