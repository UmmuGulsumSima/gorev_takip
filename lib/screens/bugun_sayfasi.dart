import 'package:flutter/material.dart';
import '../data/depo_kapsami.dart';
import '../data/gorev_deposu.dart';
import '../models/kategori.dart';
import '../theme/uygulama_temasi.dart';
import '../utils/gorev_islemleri.dart';
import '../utils/tarih_yardimcisi.dart';
import '../widgets/bos_durum.dart';
import '../widgets/gorev_karti.dart';
import '../widgets/ilerleme_karti.dart';
import '../widgets/kategori_cipi.dart';

class BugunSayfasi extends StatefulWidget {
  const BugunSayfasi({super.key});
  @override
  State<BugunSayfasi> createState() => _BugunSayfasiState();
}

class _BugunSayfasiState extends State<BugunSayfasi> {
  final TextEditingController _aramaKontrol = TextEditingController();
  String _arama = '';
  String? _seciliKategoriId;
  DurumFiltresi _durum = DurumFiltresi.tumu;
  @override
  void dispose() {
    _aramaKontrol.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final depo = DepoKapsami.of(context);
    if (depo.yukleniyor) {
      return const Center(child: CircularProgressIndicator());
    }
    if (depo.hata != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(depo.hata!, textAlign: TextAlign.center),
              const SizedBox(height: 12),
              FilledButton(
                  onPressed: depo.yukle, child: const Text('Tekrar dene')),
            ],
          ),
        ),
      );
    }
    final bugun = DateTime.now();
    final bugununGorevleri = depo.filtrele(gun: bugun);
    final tamamlanan = bugununGorevleri.where((g) => g.tamamlandi).length;
    final sayilar = depo.kategoriSayilari(bugununGorevleri);
    final liste = depo.filtrele(
      gun: bugun,
      kategoriId: _seciliKategoriId,
      arama: _arama,
      durum: _durum,
    );
    return SafeArea(
      bottom: false,
      child: ListView.builder(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 110),
        itemCount: liste.isEmpty ? 2 : liste.length + 1,
        itemBuilder: (context, index) {
          if (index == 0) {
            return _ustAlan(
                bugun, bugununGorevleri.length, tamamlanan, sayilar);
          }
          if (liste.isEmpty) {
            return BosDurum(
              baslik: _arama.isNotEmpty
                  ? 'Aramanla eşleşen görev yok'
                  : 'Burada görev yok',
              aciklama: _arama.isNotEmpty
                  ? 'Farklı bir kelime dene ya da filtreleri temizle.'
                  : 'Sağ alttaki + butonuyla yeni bir görev ekleyebilirsin.',
            );
          }
          final gorev = liste[index - 1];
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: GorevKarti(
              key: ValueKey(gorev.id),
              gorev: gorev,
              onTap: () => GorevIslemleri.detayaGit(context, gorev),
              onDurumDegistir: () => depo.durumDegistir(gorev.id),
              onUzunBasma: () =>
                  GorevIslemleri.secenekleriGoster(context, gorev),
            ),
          );
        },
      ),
    );
  }

  Widget _ustAlan(
      DateTime bugun, int toplam, int tamamlanan, Map<String, int> sayilar) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Bugün',
                    style: TextStyle(
                        fontSize: 34, fontWeight: FontWeight.w800, height: 1.1),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    TarihYardimcisi.baslikTarihi(bugun),
                    style: const TextStyle(
                        color: UygulamaTemasi.soluk, fontSize: 16),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Text(
                '👋 ${TarihYardimcisi.selamlama(bugun)}!',
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        IlerlemeKarti(tamamlanan: tamamlanan, toplam: toplam),
        const SizedBox(height: 16),
        TextField(
          controller: _aramaKontrol,
          textInputAction: TextInputAction.search,
          onChanged: (deger) => setState(() => _arama = deger),
          decoration: InputDecoration(
            hintText: 'Görevlerde ara...',
            prefixIcon: const Icon(Icons.search_rounded),
            suffixIcon: _arama.isEmpty
                ? null
                : IconButton(
                    tooltip: 'Aramayı temizle',
                    icon: const Icon(Icons.close_rounded),
                    onPressed: () {
                      _aramaKontrol.clear();
                      setState(() => _arama = '');
                    },
                  ),
          ),
        ),
        const SizedBox(height: 14),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              KategoriCipi(
                etiket: 'Tümü',
                sayi: toplam,
                renk: UygulamaTemasi.birincil,
                secili: _seciliKategoriId == null,
                onTap: () => setState(() => _seciliKategoriId = null),
              ),
              for (final Kategori k in Kategoriler.tumu)
                if ((sayilar[k.id] ?? 0) > 0 || _seciliKategoriId == k.id)
                  KategoriCipi(
                    etiket: k.ad,
                    sayi: sayilar[k.id] ?? 0,
                    renk: k.renk,
                    ikon: k.ikon,
                    secili: _seciliKategoriId == k.id,
                    onTap: () => setState(
                      () => _seciliKategoriId =
                          _seciliKategoriId == k.id ? null : k.id,
                    ),
                  ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        const Text('Görevler',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700)),
        const SizedBox(height: 6),
        Row(
          children: [
            for (final d in DurumFiltresi.values) _durumButonu(d),
          ],
        ),
        const SizedBox(height: 10),
        const Row(
          children: [
            Icon(Icons.touch_app_outlined,
                size: 18, color: UygulamaTemasi.soluk),
            SizedBox(width: 6),
            Expanded(
              child: Text(
                'Daha fazla seçenek için göreve uzun bas',
                style: TextStyle(color: UygulamaTemasi.soluk),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
      ],
    );
  }

  Widget _durumButonu(DurumFiltresi d) {
    final secili = _durum == d;
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: () => setState(() => _durum = d),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: secili ? UygulamaTemasi.birincil : Colors.transparent,
              width: 2,
            ),
          ),
        ),
        child: Text(
          d.etiket,
          style: TextStyle(
            fontSize: 13.5,
            fontWeight: secili ? FontWeight.w700 : FontWeight.w500,
            color: secili ? UygulamaTemasi.birincil : UygulamaTemasi.soluk,
          ),
        ),
      ),
    );
  }
}
