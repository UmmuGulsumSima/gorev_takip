import 'package:flutter/material.dart';
import '../models/gorev.dart';
import '../models/kategori.dart';

class OncelikRozeti extends StatelessWidget {
  const OncelikRozeti({super.key, required this.oncelik});
  final Oncelik oncelik;
  @override
  Widget build(BuildContext context) {
    return EtiketRozeti(
      metin: '${oncelik.etiket} öncelik',
      renk: oncelik.renk,
      ikon: Icons.flag_rounded,
    );
  }
}

class KategoriRozeti extends StatelessWidget {
  const KategoriRozeti({super.key, required this.kategori});
  final Kategori kategori;
  @override
  Widget build(BuildContext context) {
    return EtiketRozeti(
        metin: kategori.ad, renk: kategori.renk, ikon: kategori.ikon);
  }
}

class EtiketRozeti extends StatelessWidget {
  const EtiketRozeti({
    super.key,
    required this.metin,
    required this.renk,
    this.ikon,
  });
  final String metin;
  final Color renk;
  final IconData? ikon;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: renk.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (ikon != null) ...[
            Icon(ikon, size: 15, color: renk),
            const SizedBox(width: 4),
          ],
          Text(
            metin,
            style: TextStyle(
                color: renk, fontWeight: FontWeight.w600, fontSize: 13),
          ),
        ],
      ),
    );
  }
}
