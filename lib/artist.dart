import 'package:flutter/material.dart';

class Artist {
  final String name;
  final String role;
  final String bio;
  final String price;
  final String specialty;
  final List<String> tags;
  final Color color;

  const Artist({
    required this.name,
    required this.role,
    required this.bio,
    required this.price,
    required this.specialty,
    required this.tags,
    required this.color,
  });
}

const artists = [
  Artist(
    name: 'Marta Studio',
    role: 'Brand Designer',
    bio: 'Creates modern brand identities, logos, and visual systems.',
    price: 'From €120',
    specialty: 'Clean brand systems with strong logo direction.',
    tags: ['Branding', 'Logo', 'Packaging'],
    color: Color(0xFFFFB703),
  ),
  Artist(
    name: 'Lina Draws',
    role: 'Illustrator',
    bio: 'Specialized in character art, book illustrations, and posters.',
    price: 'From €80',
    specialty: 'Clean brand systems with strong logo direction.',
    tags: ['Illustration', 'Characters', 'Posters'],
    color: Color(0xFFFB7185),
  ),
  Artist(
    name: 'Pixel Marko',
    role: 'UI/UX Designer',
    bio: 'Designs clean websites, apps, landing pages, and prototypes.',
    price: 'From €150',
    specialty: 'Clean brand systems with strong logo direction.',
    tags: ['UI/UX', 'Web', 'Apps'],
    color: Color(0xFF38BDF8),
  ),
  Artist(
    name: 'Ana Visuals',
    role: 'Poster Designer',
    bio: 'Bold poster design, social media visuals, and event graphics.',
    price: 'From €60',
    specialty: 'Clean brand systems with strong logo direction.',
    tags: ['Posters', 'Social Media', 'Print'],
    color: Color(0xFFA78BFA),
  ),
];