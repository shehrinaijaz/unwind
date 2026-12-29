import 'auth_repository.dart';

class Login {
  const Login(this.repo);
  final AuthRepository repo;
  Future<void> call(String email, String password) => repo.login(email.trim(), password);
}

class SignUp {
  const SignUp(this.repo);
  final AuthRepository repo;
  Future<void> call(String name, String email, String password) =>
      repo.signUp(name.trim(), email.trim(), password);
}
