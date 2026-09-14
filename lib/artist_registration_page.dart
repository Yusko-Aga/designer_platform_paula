import 'package:flutter/material.dart';

class ArtistRegistrationPage extends StatelessWidget {
  const ArtistRegistrationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F4EF),
      appBar: AppBar(
        title: const Text('Registracija autora'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: ListView(
        padding: const EdgeInsets.all(32),
        children: [
          const Text(
            'Postani autor',
            style: TextStyle(fontSize: 42, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 12),
          const Text(
            'Ispuni osnovne podatke o sebi, svojem radu i uslugama. Ovo je trenutačno ogledni obrazac.',
            style: TextStyle(fontSize: 18, height: 1.5),
          ),
          const SizedBox(height: 30),

          _field('Ime autora / studija'),
          _field('Područje rada'),
          _field('Kratki opis'),
          _field('Cijene usluga'),
          _field('Kontakt email'),
          _field('Link na portfolio / Instagram'),

          const SizedBox(height: 24),

          ElevatedButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Prijava autora je poslana na pregled.'),
                ),
              );
            },
            icon: const Icon(Icons.send_rounded),
            label: const Text('Pošalji prijavu'),
          ),
        ],
      ),
    );
  }

  Widget _field(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextField(
        maxLines: label == 'Kratki opis' ? 4 : 1,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}