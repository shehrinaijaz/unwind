class AuthFailure implements Exception {
  const AuthFailure(this.message);
  final String message;
}

abstract class AuthRepository {
  bool get isLoggedIn;
  Future<void> login(String email, String password);
  Future<void> signUp(String name, String email, String password);
  Future<void> logout();
}
