import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:unwind/core/theme.dart';
import 'package:unwind/core/widgets/common.dart';
import 'auth_screens.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _name = TextEditingController();
  final _user = FirebaseAuth.instance.currentUser!;
  late final _doc =
  FirebaseFirestore.instance.collection('users').doc(_user.uid);
  bool _busy = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _message(String text) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  // READ
  Future<void> _load() async {
    try {
      final snap = await _doc.get();
      if (!mounted) return;
      _name.text = snap.data()?['name'] as String? ?? '';
    } on FirebaseException catch (e) {
      _message('Could not load profile (${e.code})');
    }
    if (mounted) setState(() => _busy = false);
  }

  // UPDATE
  Future<void> _update() async {
    if (_name.text.trim().isEmpty) {
      _message('Enter your name');
      return;
    }
    setState(() => _busy = true);
    try {
      await _doc.set({'name': _name.text.trim(), 'email': _user.email});
      _message('Name updated');
    } on FirebaseException catch (e) {
      _message('Update failed (${e.code})');
    }
    if (mounted) setState(() => _busy = false);
  }

  // DELETE
  Future<void> _delete() async {
    var password = '';
    final yes = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete account?'),
        content: TextField(
          obscureText: true,
          onChanged: (v) => password = v,
          decoration:
          const InputDecoration(labelText: 'Enter your password'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (yes != true || !mounted) return;

    setState(() => _busy = true);
    try {
      await _user.reauthenticateWithCredential(EmailAuthProvider.credential(
          email: _user.email!, password: password));
      await _doc.delete();
      await _user.delete();
      if (!mounted) return;
      Navigator.of(context).pushAndRemoveUntil(
          fadeRoute(const LoginScreen()), (_) => false);
    } on FirebaseException catch (e) {
      _message('Delete failed (${e.code})');
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(children: [
        GradientBg(
          colors: const [
            Color(0xFFCFC4F4),
            Color(0xFFE6E2FB),
            Color(0xFFFBE9EA)
          ],
          child: SafeArea(
            child: ListView(padding: const EdgeInsets.all(24), children: [
              const LotusLogo(lotusSize: 36, textSize: 20),
              const SizedBox(height: 30),
              Text('My Profile',
                  textAlign: TextAlign.center, style: AppText.heading(36)),
              const SizedBox(height: 24),
              TextField(
                controller: _name,
                decoration: InputDecoration(
                  labelText: 'Name',
                  filled: true,
                  fillColor: AppColors.glass,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16)),
                ),
              ),
              const SizedBox(height: 12),
              Text(_user.email ?? '',
                  textAlign: TextAlign.center, style: AppText.body(14)),
              const SizedBox(height: 24),
              if (_busy)
                const Center(child: CircularProgressIndicator())
              else ...[
                PrimaryButton(label: 'Update name', onPressed: _update),
                TextButton(
                  onPressed: _delete,
                  child: const Text('Delete account',
                      style: TextStyle(color: Colors.red)),
                ),
              ],
            ]),
          ),
        ),
        const BackCircle(),
      ]),
    );
  }
}