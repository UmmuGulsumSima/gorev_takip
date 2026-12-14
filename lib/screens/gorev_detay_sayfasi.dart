import 'package:flutter/material.dart';
import '../data/depo_kapsami.dart';
import '../models/gorev.dart';
import '../theme/uygulama_temasi.dart';
import '../utils/gorev_islemleri.dart';
import '../utils/tarih_yardimcisi.dart';
import '../widgets/ilerleme_cubugu.dart';
import '../widgets/oncelik_rozeti.dart';

class GorevDetaySayfasi extends StatelessWidget {
  const GorevDetaySayfasi({super.key, required this.gorevId});
  final String gorevId;
  @override
  Widget build(BuildContext context) {
    final depo = DepoKapsami.of(context);
    final Gorev? gorev = depo.bul(gorevId);
    if (gorev == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: Text('Bu görev artık mevcut değil.')),
      );
    }
    final kategori = gorev.kategori;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Görev Detayı'),
        actions: [
          IconButton(
            tooltip: 'Düzenle',
            icon: const Icon(Icons.edit_outlined),
            onPressed: () => GorevIslemleri.duzenle(context, gorev),
          ),
          IconButton(
            tooltip: 'Sil',
            icon: const Icon(Icons.delete_outline_rounded),
            onPressed: () =>
                GorevIslemleri.sil(context, gorev, sayfayiKapat: true),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              KategoriRozeti(kategori: kategori),
              OncelikRozeti(oncelik: gorev.oncelik),
              if (gorev.tamamlandi)
                const EtiketRozeti(
                  metin: 'Tamamlandı',
                  renk: UygulamaTemasi.basari,
                  ikon: Icons.check_circle_rounded,
                ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            gorev.baslik,
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w800,
              height: 1.2,
              decoration: gorev.tamamlandi ? TextDecoration.lineThrough : null,
              color:
                  gorev.tamamlandi ? UygulamaTemasi.soluk : UygulamaTemasi.yazi,
            ),
          ),
          if (gorev.aciklama != null && gorev.aciklama!.isNotEmpty) ...[
            const SizedBox(height: 10),
            Text(
              gorev.aciklama!,
              style: const TextStyle(
                  fontSize: 16, color: UygulamaTemasi.soluk, height: 1.4),
            ),
          ],
          const SizedBox(height: 20),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.calendar_month_rounded,
                      color: UygulamaTemasi.birincil),
                  title: const Text('Tarih'),
                  subtitle: Text(
                    '${TarihYardimcisi.uzunTarih(gorev.tarih)}  ·  ${TarihYardimcisi.goreliTarih(gorev.tarih)}',
                  ),
                ),
                const Divider(height: 1, indent: 16, endIndent: 16),
                ListTile(
                  leading: const Icon(Icons.notifications_none_rounded,
                      color: UygulamaTemasi.birincil),
                  title: const Text('Hatırlatma saati'),
                  subtitle: Text(gorev.saat ?? 'Saat belirtilmedi'),
                ),
              ],
            ),
          ),
          if (gorev.etiketler.isNotEmpty) ...[
            const SizedBox(height: 20),
            const _BolumBasligi('Etiketler'),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final etiket in gorev.etiketler)
                  EtiketRozeti(
                      metin: '#$etiket', renk: UygulamaTemasi.birincil),
              ],
            ),
          ],
          const SizedBox(height: 20),
          Row(
            children: [
              const Expanded(child: _BolumBasligi('Kontrol Listesi')),
              if (gorev.altGorevler.isNotEmpty)
                Text(
                  '${gorev.tamamlananAltGorevSayisi}/${gorev.altGorevler.length}',
                  style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      color: UygulamaTemasi.birincil),
                ),
            ],
          ),
          const SizedBox(height: 10),
          IlerlemeCubugu(oran: gorev.ilerleme, yukseklik: 8),
          const SizedBox(height: 10),
          if (gorev.altGorevler.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 8),
              child: Text(
                'Bu görevde alt görev yok. Düzenle butonundan ekleyebilirsin.',
                style: TextStyle(color: UygulamaTemasi.soluk),
              ),
            )
          else
            Card(
              child: Column(
                children: [
                  for (var i = 0; i < gorev.altGorevler.length; i++)
                    CheckboxListTile(
                      value: gorev.altGorevler[i].tamamlandi,
                      onChanged: (_) => depo.altGorevDegistir(gorev.id, i),
                      controlAffinity: ListTileControlAffinity.leading,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18)),
                      title: Text(
                        gorev.altGorevler[i].baslik,
                        style: TextStyle(
                          decoration: gorev.altGorevler[i].tamamlandi
                              ? TextDecoration.lineThrough
                              : null,
                          color: gorev.altGorevler[i].tamamlandi
                              ? UygulamaTemasi.soluk
                              : UygulamaTemasi.yazi,
                        ),
                      ),
                    ),
                ],
              ),
            ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
          child: gorev.tamamlandi
              ? OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(52),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                  ),
                  onPressed: () => depo.durumDegistir(gorev.id),
                  icon: const Icon(Icons.undo_rounded),
                  label: const Text('Tamamlanmadı olarak işaretle'),
                )
              : FilledButton.icon(
                  style: FilledButton.styleFrom(
                      backgroundColor: UygulamaTemasi.basari),
                  onPressed: () => depo.durumDegistir(gorev.id),
                  icon: const Icon(Icons.done_all_rounded),
                  label: const Text('Tamamlandı olarak işaretle'),
                ),
        ),
      ),
    );
  }
}

class _BolumBasligi extends StatelessWidget {
  const _BolumBasligi(this.metin);
  final String metin;
  @override
  Widget build(BuildContext context) {
    return Text(metin,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700));
  }
}
