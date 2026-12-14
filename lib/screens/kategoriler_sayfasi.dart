import 'package:flutter/material.dart';
import '../data/depo_kapsami.dart';
import '../models/kategori.dart';
import '../routes/rotalar.dart';
import '../theme/uygulama_temasi.dart';
import '../widgets/ilerleme_cubugu.dart';

class KategorilerSayfasi extends StatelessWidget {
  const KategorilerSayfasi({super.key});
  @override
  Widget build(BuildContext context) {
    final depo = DepoKapsami.of(context);
    final bekleyenToplam = depo.gorevler.where((g) => !g.tamamlandi).length;
    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 110),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Kategoriler',
              style: TextStyle(
                  fontSize: 34, fontWeight: FontWeight.w800, height: 1.1),
            ),
            const SizedBox(height: 4),
            const Text(
              'Görevlerini alanlara göre keşfet',
              style: TextStyle(color: UygulamaTemasi.soluk, fontSize: 16),
            ),
            const SizedBox(height: 18),
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Stack(
                children: [
                  Image.asset(
                    'assets/images/banner.png',
                    height: 140,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    alignment: Alignment.centerRight,
                  ),
                  Positioned(
                    left: 20,
                    top: 0,
                    bottom: 0,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Küçük adımlar,\nbüyük başarılar.',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            height: 1.2,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.25),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            '$bekleyenToplam görev seni bekliyor',
                            style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w600),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            const Text('Tüm alanlar',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
            const SizedBox(height: 12),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: Kategoriler.tumu.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,
                childAspectRatio: 0.95,
              ),
              itemBuilder: (context, index) {
                final kategori = Kategoriler.tumu[index];
                final gorevler = depo.gorevler
                    .where((g) => g.kategoriId == kategori.id)
                    .toList();
                final biten = gorevler.where((g) => g.tamamlandi).length;
                return _KategoriKarti(
                  kategori: kategori,
                  toplam: gorevler.length,
                  tamamlanan: biten,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _KategoriKarti extends StatelessWidget {
  const _KategoriKarti({
    required this.kategori,
    required this.toplam,
    required this.tamamlanan,
  });
  final Kategori kategori;
  final int toplam;
  final int tamamlanan;
  @override
  Widget build(BuildContext context) {
    final bekleyen = toplam - tamamlanan;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.pushNamed(
          context,
          Rotalar.kategoriGorevleri,
          arguments: kategori.id,
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: kategori.renk.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(kategori.ikon, color: kategori.renk, size: 26),
              ),
              const Spacer(),
              Text(
                kategori.ad,
                style:
                    const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 2),
              Text(
                toplam == 0
                    ? 'Henüz görev yok'
                    : '$toplam görev · $bekleyen bekliyor',
                style:
                    const TextStyle(color: UygulamaTemasi.soluk, fontSize: 13),
              ),
              const SizedBox(height: 10),
              IlerlemeCubugu(
                oran: toplam == 0 ? 0 : tamamlanan / toplam,
                yukseklik: 6,
                renk: kategori.renk,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
