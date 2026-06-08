import 'package:flutter/material.dart';
import 'artist.dart';

class ArtistProfilePage extends StatelessWidget {
  final Artist artist;

  const ArtistProfilePage({
    super.key,
    required this.artist,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F4EF),
      appBar: AppBar(
        title: Text(artist.name),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: ListView(
        padding: const EdgeInsets.all(32),
        children: [
          Container(
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: artist.color,
              borderRadius: BorderRadius.circular(32),
            ),
            child: Column(
              children: [
                const Icon(
                  Icons.palette_rounded,
                  size: 110,
                  color: Colors.white,
                ),
                const SizedBox(height: 20),
                Text(
                  artist.name,
                  style: const TextStyle(
                    fontSize: 42,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                  ),
                ),
                Text(
                  artist.role,
                  style: const TextStyle(
                    fontSize: 20,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),

          Text(
            'O autoru',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 12),
          Text(
            artist.bio,
            style: const TextStyle(fontSize: 18, height: 1.5),
          ),

          const SizedBox(height: 32),
          Text(
            'Usluge',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 12),
          Text(
            artist.price,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 32),
          Text(
            'Vještine',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: artist.tags.map((tag) {
              return Chip(label: Text(tag));
            }).toList(),
          ),

          const SizedBox(height: 32),
          Text(
            'Pregled portfolia',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: List.generate(6, (index) {
              return Container(
                width: 180,
                height: 140,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Icon(
                  Icons.image_rounded,
                  size: 50,
                  color: artist.color,
                ),
              );
            }),
          ),

          const SizedBox(height: 40),
          ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.mail_outline),
            label: const Text('Kontaktiraj autora'),
          ),
        ],
      ),
    );
  }
}