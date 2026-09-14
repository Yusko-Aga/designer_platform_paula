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
    role: 'Dizajnerica vizualnih identiteta',
    bio: 'Oblikuje suvremene vizualne identitete, logotipe i ambalažu.',
    price: 'Od 120 €',
    specialty: 'Prepoznatljivi logotipi i dosljedni vizualni identiteti.',
    tags: ['Vizualni identitet', 'Logotipi', 'Ambalaža'],
    color: Color(0xFFFFB703),
  ),
  Artist(
    name: 'Lina Draws',
    role: 'Ilustratorica',
    bio: 'Stvara ilustracije likova, knjiga i plakata s osobnim pečatom.',
    price: 'Od 80 €',
    specialty: 'Ilustracije koje pričaju priču kroz likove i boje.',
    tags: ['Ilustracija', 'Likovi', 'Plakati'],
    color: Color(0xFFFB7185),
  ),
  Artist(
    name: 'Pixel Marko',
    role: 'Dizajner digitalnih sučelja',
    bio: 'Dizajnira pregledne mrežne stranice, aplikacije i interaktivne prototipove.',
    price: 'Od 150 €',
    specialty: 'Jasna sučelja i ugodno korisničko iskustvo.',
    tags: ['Digitalna sučelja', 'Mrežne stranice', 'Aplikacije'],
    color: Color(0xFF38BDF8),
  ),
  Artist(
    name: 'Ana Visuals',
    role: 'Dizajnerica plakata',
    bio: 'Izrađuje upečatljive plakate, objave za društvene mreže i vizuale događanja.',
    price: 'Od 60 €',
    specialty: 'Odvažne kompozicije za tisak i društvene mreže.',
    tags: ['Plakati', 'Društvene mreže', 'Tisak'],
    color: Color(0xFFA78BFA),
  ),
];