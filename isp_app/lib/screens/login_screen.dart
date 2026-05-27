import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/auth_service.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _accountCtrl = TextEditingController(text: 'NL-48291');
  final _passCtrl = TextEditingController(text: '1234');
  bool _obscure = true;

  @override
  void dispose() {
    _accountCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;
    final auth = context.read<AuthService>();
    final ok = await auth.login(_accountCtrl.text.trim(), _passCtrl.text.trim());
    if (ok && mounted) {
      Navigator.pushReplacement(
        context, MaterialPageRoute(builder: (_) => const HomeScreen()));
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthService>();
    return Scaffold(
      backgroundColor: const Color(0xFF0052CC),
      body: SafeArea(
        child: Column(
          children: [
            const Expanded(
              flex: 2,
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.wifi, size: 60, color: Colors.white),
                    SizedBox(height: 12),
                    Text('NetLink ISP', style: TextStyle(
                      fontSize: 26, fontWeight: FontWeight.w800,
                      color: Colors.white)),
                    SizedBox(height: 4),
                    Text('Manage your internet, anywhere.',
                      style: TextStyle(color: Colors.white70, fontSize: 13)),
                  ],
                ),
              ),
            ),
            Expanded(
              flex: 4,
              child: Container(
                padding: const EdgeInsets.all(28),
                decoration: const BoxDecoration(
                  color: Color(0xFFF4F5F7),
                  borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text('Sign In', style: TextStyle(
                        fontSize: 22, fontWeight: FontWeight.w800,
                        color: Color(0xFF172B4D))),
                      const SizedBox(height: 4),
                      const Text('Use your ISP account number and password',
                        style: TextStyle(fontSize: 12, color: Color(0xFF6B778C))),
                      const SizedBox(height: 22),
                      TextFormField(
                        controller: _accountCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Account Number',
                          prefixIcon: Icon(Icons.badge_outlined),
                          hintText: 'e.g. NL-48291',
                        ),
                        validator: (v) => (v == null || v.isEmpty)
                            ? 'Enter your account number' : null,
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: _passCtrl,
                        obscureText: _obscure,
                        decoration: InputDecoration(
                          labelText: 'Password',
                          prefixIcon: const Icon(Icons.lock_outline),
                          suffixIcon: IconButton(
                            icon: Icon(_obscure
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined),
                            onPressed: () => setState(() => _obscure = !_obscure),
                          ),
                        ),
                        validator: (v) => (v == null || v.isEmpty)
                            ? 'Enter your password' : null,
                      ),
                      if (auth.error != null) ...[
                        const SizedBox(height: 10),
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFEBE6),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(auth.error!,
                            style: const TextStyle(color: Color(0xFFBF2600), fontSize: 13)),
                        ),
                      ],
                      const SizedBox(height: 20),
                      SizedBox(
                        height: 50,
                        child: ElevatedButton(
                          onPressed: auth.isLoading ? null : _login,
                          child: auth.isLoading
                              ? const SizedBox(width: 22, height: 22,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2.5, color: Colors.white))
                              : const Text('Sign In'),
                        ),
                      ),
                      const SizedBox(height: 14),
                      Center(
                        child: TextButton(
                          onPressed: () {
                            showDialog(context: context, builder: (_) => AlertDialog(
                              title: const Text('Forgot Password'),
                              content: const Text(
                                'Call 01-555-2023 or visit your nearest NetLink office to reset your password.'),
                              actions: [TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text('OK'))],
                            ));
                          },
                          child: const Text('Forgot password?',
                            style: TextStyle(color: Color(0xFF0052CC))),
                        ),
                      ),
                      const Spacer(),
                      Center(
                        child: Text('Demo: Account NL-48291 / Password 1234',
                          style: TextStyle(fontSize: 11,
                              color: Colors.grey.shade500)),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
