import 'package:flutter/material.dart';
import 'package:unwind/core/theme.dart';
import 'package:unwind/core/widgets/common.dart';
import 'package:unwind/features/session/presentation/views/need_screen.dart';
import 'auth_view_model.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});
  @override
  Widget build(BuildContext context) => const _AuthForm(isSignUp: false);
}

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});
  @override
  Widget build(BuildContext context) => const _AuthForm(isSignUp: true);
}

class _AuthForm extends StatefulWidget {
  const _AuthForm({required this.isSignUp});
  final bool isSignUp;
  @override
  State<_AuthForm> createState() => _AuthFormState();
}

class _AuthFormState extends State<_AuthForm> {
  final _key = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _pass = TextEditingController();
  final _confirm = TextEditingController();
  bool _hide = true;

  @override
  void initState() {
    super.initState();
    authViewModel.clearError();
  }

  @override
  void dispose() {
    for (final c in [_name, _email, _pass, _confirm]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _submit() async {
    if (authViewModel.busy || !_key.currentState!.validate()) return;
    final ok = widget.isSignUp
        ? await authViewModel.signUp(_name.text, _email.text, _pass.text)
        : await authViewModel.login(_email.text, _pass.text);
    if (ok && mounted) {
      Navigator.of(context).pushAndRemoveUntil(fadeRoute(const NeedScreen()), (_) => false);
    }
  }

  Widget _field(String label, TextEditingController c, String? Function(String) check, {bool secret = false}) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: TextFormField(
          controller: c,
          obscureText: secret && _hide,
          validator: (v) => check(v ?? ''),
          decoration: InputDecoration(
            labelText: label,
            filled: true,
            fillColor: AppColors.glass,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
            suffixIcon: secret
                ? IconButton(
                    onPressed: () => setState(() => _hide = !_hide),
                    icon: Icon(_hide ? Icons.visibility_outlined : Icons.visibility_off_outlined),
                  )
                : null,
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final up = widget.isSignUp;
    return Scaffold(
      body: Stack(children: [
        GradientBg(
          colors: const [Color(0xFFCFC4F4), Color(0xFFE6E2FB), Color(0xFFD9E6FB), Color(0xFFFBE9EA)],
          child: SafeArea(
            child: Form(
              key: _key,
              child: ListenableBuilder(
                listenable: authViewModel,
                builder: (context, _) => ListView(padding: const EdgeInsets.all(24), children: [
                  const LotusLogo(lotusSize: 36, textSize: 20),
                  Image.asset('assets/img/moon.png', height: up ? 90 : 160),
                  Text(up ? 'Create account' : 'Welcome back', textAlign: TextAlign.center, style: AppText.heading(36)),
                  Text(up ? 'Start your calm moments.' : 'Your quiet place is waiting.',
                      textAlign: TextAlign.center, style: AppText.body(14)),
                  const SizedBox(height: 20),
                  if (up) _field('Name', _name, (v) => v.trim().isEmpty ? 'Enter your name' : null),
                  _field('Email', _email, (v) => v.contains('@') ? null : 'Enter a valid email'),
                  _field('Password', _pass, (v) => v.length < 6 ? 'At least 6 characters' : null, secret: true),
                  if (up)
                    _field('Confirm password', _confirm, (v) => v != _pass.text ? 'Passwords do not match' : null, secret: true),
                  if (authViewModel.error != null)
                    Text(authViewModel.error!, textAlign: TextAlign.center, style: AppText.body(13, color: Colors.red.shade800)),
                  const SizedBox(height: 12),
                  Center(
                    child: authViewModel.busy
                        ? const CircularProgressIndicator()
                        : PrimaryButton(label: up ? 'Sign Up' : 'Login', onPressed: _submit),
                  ),
                  TextButton(
                    onPressed: () => up
                        ? Navigator.of(context).pop()
                        : Navigator.of(context).push(fadeRoute(const SignUpScreen())),
                    child: Text(up ? 'Already have an account? Login' : 'Create an account'),
                  ),
                ]),
              ),
            ),
          ),
        ),
        const BackCircle(),
      ]),
    );
  }
}

class LogoutButton extends StatelessWidget {
  const LogoutButton({super.key});
  @override
  Widget build(BuildContext context) {
    if (!authViewModel.isLoggedIn) return const SizedBox.shrink();
    return IconButton(
      tooltip: 'Logout',
      icon: const Icon(Icons.logout, color: AppColors.ink),
      onPressed: () async {
        await authViewModel.logout();
        if (context.mounted) {
          Navigator.of(context).pushAndRemoveUntil(fadeRoute(const LoginScreen()), (_) => false);
        }
      },
    );
  }
}
