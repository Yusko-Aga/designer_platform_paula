import 'package:flutter/material.dart';
import 'auth_state.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  String? error;

  void login() {
    if (usernameController.text == 'admin' &&
        passwordController.text == 'admin') {
        AuthState.login('admin');
        Navigator.pop(context, true);
    } else {
      setState(() {
        error = 'Pogrešno korisničko ime ili lozinka.';
      });
    }
  }

  void googleLogin() {
    AuthState.isLoggedIn = true;
    AuthState.username = 'Google korisnik';

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F4EF),
      appBar: AppBar(
        title: const Text('Prijava'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: Center(
        child: Container(
          width: 420,
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(28),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Prijava',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900),
              ),
              const SizedBox(height: 20),

              TextField(
                controller: usernameController,
                decoration: const InputDecoration(
                  labelText: 'Korisničko ime',
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 14),

              TextField(
                controller: passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Lozinka',
                  border: OutlineInputBorder(),
                ),
              ),

              if (error != null) ...[
                const SizedBox(height: 12),
                Text(error!, style: const TextStyle(color: Colors.red)),
              ],

              const SizedBox(height: 20),

              ElevatedButton.icon(
                onPressed: login,
                icon: const Icon(Icons.login),
                label: const Text('Prijavi se'),
              ),

              const SizedBox(height: 14),

              OutlinedButton.icon(
                onPressed: googleLogin,
                icon: const Icon(Icons.g_mobiledata_rounded),
                label: const Text('Nastavi s Google računom'),
              ),

              const SizedBox(height: 14),

              const Text(
                'Demo prijava: admin / admin',
                style: TextStyle(color: Color(0xFF6B7280)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}