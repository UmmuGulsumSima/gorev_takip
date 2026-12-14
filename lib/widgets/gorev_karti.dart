import 'package:flutter/material.dart';
import '../models/gorev.dart';
import '../theme/uygulama_temasi.dart';
import '../utils/tarih_yardimcisi.dart';

class GorevKarti extends StatelessWidget {
  const GorevKarti({
    super.key,
    required this.gorev,
    required this.onTap,
    required this.onDurumDegistir,
    this.onUzunBasma,
    this.tarihiGoster = false,
  });
  final Gorev gorev;
  final VoidCallback onTap;
  final VoidCallback onDurumDegistir;
  final VoidCallback? onUzunBasma;
  final bool tarihiGoster;
  @override
  Widget build(BuildContext context) {
    final kategori = gorev.kategori;
    final bitti = gorev.tamamlandi;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        onLongPress: onUzunBasma,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(8, 14, 14, 14),
          child: Row(
            children: [
              IconButton(
                onPressed: onDurumDegistir,
                tooltip: bitti
                    ? 'Tamamlanmadı olarak işaretle'
                    : 'Tamamlandı olarak işaretle',
                icon: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  transitionBuilder: (child, animasyon) =>
                      ScaleTransition(scale: animasyon, child: child),
                  child: bitti
                      ? const Icon(Icons.check_circle_rounded,
                          key: ValueKey('bitti'),
                          color: UygulamaTemasi.basari,
                          size: 32)
                      : const Icon(Icons.radio_button_unchecked_rounded,
                          key: ValueKey('bekliyor'),
                          color: Color(0xFF9AA1B2),
                          size: 32),
                ),
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      gorev.baslik,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 16.5,
                        fontWeight: FontWeight.w600,
                        color:
                            bitti ? UygulamaTemasi.soluk : UygulamaTemasi.yazi,
                        decoration: bitti ? TextDecoration.lineThrough : null,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 12,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        if (tarihiGoster)
                          _BilgiParcasi(
                            ikon: Icons.calendar_today_rounded,
                            metin: TarihYardimcisi.goreliTarih(gorev.tarih),
                          ),
                        if (gorev.saat != null)
                          _BilgiParcasi(
                              ikon: Icons.notifications_rounded,
                              metin: gorev.saat!),
                        _BilgiParcasi(
                            ikon: kategori.ikon,
                            metin: kategori.ad,
                            renk: kategori.renk),
                        if (gorev.altGorevler.isNotEmpty)
                          _BilgiParcasi(
                            ikon: Icons.checklist_rounded,
                            metin:
                                '${gorev.tamamlananAltGorevSayisi}/${gorev.altGorevler.length}',
                          ),
                        if (bitti)
                          const _BilgiParcasi(
                            ikon: Icons.check_circle_rounded,
                            metin: 'Tamamlandı',
                            renk: UygulamaTemasi.basari,
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Tooltip(
                message: '${gorev.oncelik.etiket} öncelik',
                child: Container(
                  width: 5,
                  height: 36,
                  decoration: BoxDecoration(
                    color:
                        gorev.oncelik.renk.withValues(alpha: bitti ? 0.4 : 1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BilgiParcasi extends StatelessWidget {
  const _BilgiParcasi({required this.ikon, required this.metin, this.renk});
  final IconData ikon;
  final String metin;
  final Color? renk;
  @override
  Widget build(BuildContext context) {
    final r = renk ?? UygulamaTemasi.soluk;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(ikon, size: 15, color: r),
        const SizedBox(width: 4),
        Text(metin,
            style: TextStyle(
                color: r, fontSize: 13.5, fontWeight: FontWeight.w500)),
      ],
    );
  }
}
