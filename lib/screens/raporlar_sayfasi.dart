import 'package:flutter/material.dart';
import '../data/depo_kapsami.dart';
import '../models/gorev.dart';
import '../models/kategori.dart';
import '../theme/uygulama_temasi.dart';
import '../utils/tarih_yardimcisi.dart';
import '../widgets/ilerleme_cubugu.dart';

class RaporlarSayfasi extends StatelessWidget {
  const RaporlarSayfasi({super.key});
  @override
  Widget build(BuildContext context) {
    final depo = DepoKapsami.of(context);
    final tum = depo.gorevler;
    final biten = tum.where((g) => g.tamamlandi).length;
    final bekleyen = tum.length - biten;
    final oran = tum.isEmpty ? 0.0 : biten / tum.length;
    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        children: [
          const Text(
            'Raporlar',
            style: TextStyle(
                fontSize: 34, fontWeight: FontWeight.w800, height: 1.1),
          ),
          const SizedBox(height: 4),
          const Text(
            'Genel ilerlemene bir göz at',
            style: TextStyle(color: UygulamaTemasi.soluk, fontSize: 16),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                  child: _OzetKutusu(
                      baslik: 'Toplam',
                      deger: '${tum.length}',
                      ikon: Icons.list_alt_rounded,
                      renk: UygulamaTemasi.birincil)),
              const SizedBox(width: 10),
              Expanded(
                  child: _OzetKutusu(
                      baslik: 'Biten',
                      deger: '$biten',
                      ikon: Icons.check_circle_rounded,
                      renk: UygulamaTemasi.basari)),
              const SizedBox(width: 10),
              Expanded(
                  child: _OzetKutusu(
                      baslik: 'Bekleyen',
                      deger: '$bekleyen',
                      ikon: Icons.hourglass_bottom_rounded,
                      renk: const Color(0xFFF2994A))),
            ],
          ),
          const SizedBox(height: 14),
          _Kart(
            baslik: 'Genel tamamlama',
            sag: '%${(oran * 100).round()}',
            child: IlerlemeCubugu(oran: oran, yukseklik: 12),
          ),
          const SizedBox(height: 14),
          _Kart(
            baslik: 'Kategorilere göre',
            child: Column(
              children: [
                for (final k in Kategoriler.tumu) _kategoriSatiri(k, tum),
              ],
            ),
          ),
          const SizedBox(height: 14),
          _Kart(
            baslik: 'Bekleyen görevlerin önceliği',
            child: Row(
              children: [
                for (final o in Oncelik.values)
                  Expanded(
                    child: Column(
                      children: [
                        Text(
                          '${tum.where((g) => g.oncelik == o && !g.tamamlandi).length}',
                          style: TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.w800,
                              color: o.renk),
                        ),
                        Text(o.etiket,
                            style:
                                const TextStyle(color: UygulamaTemasi.soluk)),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          _Kart(
            baslik: 'Önümüzdeki 7 gün',
            child: _HaftalikGrafik(gorevler: tum),
          ),
          const SizedBox(height: 18),
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              minimumSize: const Size.fromHeight(50),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
            ),
            onPressed: () => _jsonGoster(context, depo.jsonOlarakDisaAktar()),
            icon: const Icon(Icons.data_object_rounded),
            label: const Text('Verileri JSON olarak görüntüle'),
          ),
        ],
      ),
    );
  }

  Widget _kategoriSatiri(Kategori k, List<Gorev> tum) {
    final liste = tum.where((g) => g.kategoriId == k.id);
    final toplam = liste.length;
    final biten = liste.where((g) => g.tamamlandi).length;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        children: [
          Icon(k.ikon, color: k.renk, size: 20),
          const SizedBox(width: 10),
          SizedBox(
              width: 78,
              child: Text(k.ad,
                  style: const TextStyle(fontWeight: FontWeight.w600))),
          Expanded(
            child: IlerlemeCubugu(
                oran: toplam == 0 ? 0 : biten / toplam,
                yukseklik: 8,
                renk: k.renk),
          ),
          const SizedBox(width: 10),
          SizedBox(
            width: 36,
            child: Text('$biten/$toplam',
                textAlign: TextAlign.end,
                style: const TextStyle(color: UygulamaTemasi.soluk)),
          ),
        ],
      ),
    );
  }

  void _jsonGoster(BuildContext context, String json) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('JSON çıktısı (toJson)'),
        content: SizedBox(
          width: double.maxFinite,
          height: 380,
          child: SingleChildScrollView(
            child: SelectableText(
              json,
              style: const TextStyle(fontFamily: 'monospace', fontSize: 12),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Kapat'),
          ),
        ],
      ),
    );
  }
}

class _OzetKutusu extends StatelessWidget {
  const _OzetKutusu({
    required this.baslik,
    required this.deger,
    required this.ikon,
    required this.renk,
  });
  final String baslik;
  final String deger;
  final IconData ikon;
  final Color renk;
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(ikon, color: renk),
            const SizedBox(height: 10),
            Text(deger,
                style:
                    const TextStyle(fontSize: 24, fontWeight: FontWeight.w800)),
            Text(baslik, style: const TextStyle(color: UygulamaTemasi.soluk)),
          ],
        ),
      ),
    );
  }
}

class _Kart extends StatelessWidget {
  const _Kart({required this.baslik, required this.child, this.sag});
  final String baslik;
  final String? sag;
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(baslik,
                      style: const TextStyle(
                          fontSize: 17, fontWeight: FontWeight.w700)),
                ),
                if (sag != null)
                  Text(
                    sag!,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: UygulamaTemasi.birincil,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 14),
            child,
          ],
        ),
      ),
    );
  }
}

class _HaftalikGrafik extends StatelessWidget {
  const _HaftalikGrafik({required this.gorevler});
  final List<Gorev> gorevler;
  @override
  Widget build(BuildContext context) {
    final bugun = TarihYardimcisi.gunBasi(DateTime.now());
    final gunler = List.generate(
        7, (i) => DateTime(bugun.year, bugun.month, bugun.day + i));
    final sayilar = [
      for (final gun in gunler)
        gorevler.where((g) => TarihYardimcisi.ayniGun(g.tarih, gun)).length,
    ];
    final enCok = sayilar.fold<int>(1, (a, b) => a > b ? a : b);
    return SizedBox(
      height: 150,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          for (var i = 0; i < 7; i++)
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text('${sayilar[i]}',
                      style: const TextStyle(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 4),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 400),
                    height: 90 * sayilar[i] / enCok + 4,
                    margin: const EdgeInsets.symmetric(horizontal: 6),
                    decoration: BoxDecoration(
                      gradient: i == 0 ? UygulamaTemasi.gradyan : null,
                      color: i == 0
                          ? null
                          : UygulamaTemasi.birincil.withValues(alpha: 0.25),
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    i == 0
                        ? 'Bugün'
                        : TarihYardimcisi.kisaGunler[gunler[i].weekday - 1],
                    style: TextStyle(
                      fontSize: 12,
                      color: i == 0
                          ? UygulamaTemasi.birincil
                          : UygulamaTemasi.soluk,
                      fontWeight: i == 0 ? FontWeight.w700 : FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
