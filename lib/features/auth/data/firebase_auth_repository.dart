import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import '../domain/auth_repository.dart';

class FirebaseAuthRepository implements AuthRepository {
  FirebaseAuth get _auth => FirebaseAuth.instance;

  @override
  bool get isLoggedIn => Firebase.apps.isNotEmpty && _auth.currentUser != null;

  @override
  Future<void> login(String email, String password) =>
      _guard(() => _auth.signInWithEmailAndPassword(email: email, password: password));

  @override
  Future<void> signUp(String name, String email, String password) => _guard(() async {
        final cred = await _auth.createUserWithEmailAndPassword(email: email, password: password);
        final user = cred.user!;
        try {
          await FirebaseFirestore.instance
              .collection('users')
              .doc(user.uid)
              .set({'name': name, 'email': user.email});
        } catch (_) {
          await user.delete(); // profile save na ho to account bhi na rahe
          rethrow;
        }
      });

  @override
  Future<void> logout() => _auth.signOut();

  Future<void> _guard(Future<Object?> Function() action) async {
    if (Firebase.apps.isEmpty) throw const AuthFailure('Firebase is not set up yet.');
    try {
      await action();
    } on FirebaseException catch (e) {
      throw AuthFailure(switch (e.code) {
        'invalid-credential' || 'wrong-password' || 'user-not-found' => 'Wrong email or password.',
        'email-already-in-use' => 'This email already has an account.',
        'weak-password' => 'Password is too weak.',
        'invalid-email' => 'Please enter a valid email.',
        'network-request-failed' => 'Check your internet connection.',
        _ => 'Something went wrong (${e.code}).',
      });
    }
  }
}
