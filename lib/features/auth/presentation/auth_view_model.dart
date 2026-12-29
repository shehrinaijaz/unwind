import 'package:flutter/foundation.dart';
import '../data/firebase_auth_repository.dart';
import '../domain/auth_repository.dart';
import '../domain/auth_use_cases.dart';

class AuthViewModel extends ChangeNotifier {
  AuthViewModel(this._repo);
  final AuthRepository _repo;
  bool busy = false;
  String? error;

  bool get isLoggedIn => _repo.isLoggedIn;
  Future<void> logout() => _repo.logout();
  Future<bool> login(String email, String password) => _run(() => Login(_repo)(email, password));
  Future<bool> signUp(String name, String email, String password) =>
      _run(() => SignUp(_repo)(name, email, password));

  Future<bool> _run(Future<void> Function() action) async {
    busy = true;
    error = null;
    notifyListeners();
    try {
      await action();
      return true;
    } on AuthFailure catch (e) {
      error = e.message;
      return false;
    } finally {
      busy = false;
      notifyListeners();
    }
  }

  void clearError() => error = null;
}

final authViewModel = AuthViewModel(FirebaseAuthRepository());
