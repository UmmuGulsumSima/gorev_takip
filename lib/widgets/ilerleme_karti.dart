import 'package:flutter/material.dart';
import '../theme/uygulama_temasi.dart';
import 'ilerleme_cubugu.dart';

class IlerlemeKarti extends StatelessWidget {
  const IlerlemeKarti({
    super.key,
    required this.tamamlanan,
    required this.toplam,
  });
  final int tamamlanan;
  final int toplam;
  double get _oran => toplam == 0 ? 0 : tamamlanan / toplam;
  String get _mesaj {
    if (toplam == 0) return 'Bugün için planlanmış görev yok.';
    if (tamamlanan == toplam)
      return 'Harika! Bugünkü görevlerin hepsi bitti. 🎉';
    if (tamamlanan == 0) return 'Hadi başlayalım!';
    if (_oran < 0.5) return 'İyi gidiyorsun!';
    if (_oran == 0.5) return 'Yarı yoldasın!';
    return 'Az kaldı, devam!';
  }

  @override
  Widget build(BuildContext context) {
    final yuzde = (_oran * 100).round();
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Bugünkü İlerleme',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                  ),
                ),
                Text(
                  '%$yuzde',
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                    color: UygulamaTemasi.birincil,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            IlerlemeCubugu(oran: _oran, yukseklik: 12),
            const SizedBox(height: 12),
            Text(
              _mesaj,
              style: const TextStyle(
                  color: UygulamaTemasi.birincil, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 4),
            Text(
              '$toplam görevden $tamamlanan tanesi tamamlandı',
              style: const TextStyle(color: UygulamaTemasi.soluk),
            ),
          ],
        ),
      ),
    );
  }
}
