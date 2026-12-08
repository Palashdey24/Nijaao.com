import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:nijaao_com/app/models/user_model.dart';
import 'package:nijaao_com/app/services/firebase_service.dart';

class AuthRepository {
  final fb.FirebaseAuth? _auth = FirebaseService.isInitialized
      ? fb.FirebaseAuth.instance
      : null;
  final FirebaseFirestore? _firestore = FirebaseService.isInitialized
      ? FirebaseFirestore.instance
      : null;

  UserModel? _mockUser;

  Stream<UserModel?> get authStateChanges {
    if (_auth != null) {
      return _auth!.authStateChanges().asyncMap((fbUser) async {
        if (fbUser == null) return null;
        return await getUserProfile(fbUser.uid) ??
            UserModel(
              uid: fbUser.uid,
              email: fbUser.email ?? '',
              displayName: fbUser.displayName ?? '',
              phoneNumber: fbUser.phoneNumber ?? '',
            );
      });
    }
    return Stream.value(_mockUser);
  }

  UserModel? get currentUser {
    if (_auth != null && _auth!.currentUser != null) {
      final fbUser = _auth!.currentUser!;
      return UserModel(
        uid: fbUser.uid,
        email: fbUser.email ?? '',
        displayName: fbUser.displayName ?? 'Nijaao Customer',
        phoneNumber: fbUser.phoneNumber ?? '',
      );
    }
    return _mockUser;
  }

  Future<UserModel?> signUpWithEmailAndPassword({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    if (_auth != null) {
      final credential = await _auth!.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      if (credential.user != null) {
        await credential.user!.updateDisplayName(name);
        final userModel = UserModel(
          uid: credential.user!.uid,
          email: email.trim(),
          displayName: name.trim(),
          phoneNumber: phone.trim(),
        );
        if (_firestore != null) {
          await _firestore!
              .collection('users')
              .doc(credential.user!.uid)
              .set(userModel.toMap());
        }
        return userModel;
      }
    }
    _mockUser = UserModel(
      uid: 'user_dev_123',
      email: email.trim(),
      displayName: name.trim(),
      phoneNumber: phone.trim(),
    );
    return _mockUser;
  }

  Future<UserModel?> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    if (_auth != null) {
      final credential = await _auth!.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      if (credential.user != null) {
        return await getUserProfile(credential.user!.uid);
      }
    }
    _mockUser = UserModel(
      uid: 'user_dev_123',
      email: email.trim(),
      displayName: 'Nijaao Customer',
      phoneNumber: '01800000000',
    );
    return _mockUser;
  }

  Future<void> sendPasswordResetEmail(String email) async {
    if (_auth != null) {
      await _auth!.sendPasswordResetEmail(email: email.trim());
    }
  }

  Future<void> signOut() async {
    if (_auth != null) {
      await _auth!.signOut();
    }
    _mockUser = null;
  }

  Future<UserModel?> getUserProfile(String uid) async {
    if (_firestore != null) {
      try {
        final doc = await _firestore!.collection('users').doc(uid).get();
        if (doc.exists && doc.data() != null) {
          return UserModel.fromMap(doc.data()!, uid);
        }
      } catch (_) {}
    }
    return _mockUser;
  }
}
