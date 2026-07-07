import 'package:flutter/material.dart';
import 'auth_state.dart';
import 'artist_registration_page.dart';

class RegisterPage extends StatelessWidget {
  final bool goToArtistAfterRegister;

  const RegisterPage({
    super.key,
    this.goToArtistAfterRegister = false,
  });

  void finishRegister(BuildContext context, String username) {
  AuthState.login(username);

    if (goToArtistAfterRegister) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const ArtistRegistrationPage(),
        ),
      );
    } else {
      Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final usernameController = TextEditingController();

    return Scaffold(
      backgroundColor: const Color(0xFFF7F4EF),
      appBar: AppBar(
        title: const Text('Registracija'),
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
                'Izradi račun',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900),
              ),
              const SizedBox(height: 12),
              const Text(
                'Napravi korisnički račun kako bi mogao spremati autore, slati upite i kasnije postati autor.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),

              TextField(
                controller: usernameController,
                decoration: const InputDecoration(
                  labelText: 'Korisničko ime',
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 16),

              ElevatedButton.icon(
                onPressed: () {
                  final username = usernameController.text.trim().isEmpty
                      ? 'korisnik'
                      : usernameController.text.trim();

                  finishRegister(context, username);
                },
                icon: const Icon(Icons.person_add_alt_1),
                label: const Text('Izradi račun'),
              ),

              const SizedBox(height: 14),

              OutlinedButton.icon(
                onPressed: () {
                  finishRegister(context, 'Google korisnik');
                },
                icon: const Icon(Icons.g_mobiledata_rounded),
                label: const Text('Nastavi s Google računom'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}