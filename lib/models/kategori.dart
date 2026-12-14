import 'package:flutter/material.dart';

class Kategori {
  final String id;
  final String ad;
  final IconData ikon;
  final Color renk;
  const Kategori({
    required this.id,
    required this.ad,
    required this.ikon,
    required this.renk,
  });
}

class Kategoriler {
  Kategoriler._();
  static const List<Kategori> tumu = [
    Kategori(
        id: 'is',
        ad: 'İş',
        ikon: Icons.work_outline_rounded,
        renk: Color(0xFF5B7CF7)),
    Kategori(
        id: 'saglik',
        ad: 'Sağlık',
        ikon: Icons.favorite_border_rounded,
        renk: Color(0xFF34C27A)),
    Kategori(
        id: 'spor',
        ad: 'Spor',
        ikon: Icons.fitness_center_rounded,
        renk: Color(0xFFF06A6A)),
    Kategori(
        id: 'kisisel',
        ad: 'Kişisel',
        ikon: Icons.person_outline_rounded,
        renk: Color(0xFFF2994A)),
    Kategori(
        id: 'alisveris',
        ad: 'Alışveriş',
        ikon: Icons.shopping_cart_outlined,
        renk: Color(0xFF9B6DF2)),
    Kategori(
        id: 'egitim',
        ad: 'Eğitim',
        ikon: Icons.school_outlined,
        renk: Color(0xFF2BB3C0)),
  ];
  static final Map<String, Kategori> _harita = {for (final k in tumu) k.id: k};
  static Kategori bul(String id) => _harita[id] ?? tumu.first;
}
