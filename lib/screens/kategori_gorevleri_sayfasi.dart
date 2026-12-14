import 'package:flutter/material.dart';
import '../data/depo_kapsami.dart';
import '../models/kategori.dart';
import '../utils/gorev_islemleri.dart';
import '../widgets/bos_durum.dart';
import '../widgets/gorev_karti.dart';
import '../widgets/gradyan_fab.dart';

class KategoriGorevleriSayfasi extends StatelessWidget {
  const KategoriGorevleriSayfasi({super.key, required this.kategoriId});
  final String kategoriId;
  @override
  Widget build(BuildContext context) {
    final depo = DepoKapsami.of(context);
    final Kategori kategori = Kategoriler.bul(kategoriId);
    final gorevler = depo.filtrele(kategoriId: kategoriId);
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Icon(kategori.ikon, color: kategori.renk),
            const SizedBox(width: 10),
            Text(kategori.ad),
          ],
        ),
      ),
      floatingActionButton: GradyanFab(
        ipucu: '${kategori.ad} kategorisine görev ekle',
        onPressed: () =>
            GorevIslemleri.yeniGorevEkle(context, kategoriId: kategoriId),
      ),
      body: gorevler.isEmpty
          ? Center(
              child: BosDurum(
                baslik: '${kategori.ad} kategorisinde görev yok',
                aciklama: '+ butonuyla bu kategoriye görev ekleyebilirsin.',
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 110),
              itemCount: gorevler.length,
              itemBuilder: (context, index) {
                final gorev = gorevler[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: GorevKarti(
                    key: ValueKey(gorev.id),
                    gorev: gorev,
                    tarihiGoster: true,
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
}
