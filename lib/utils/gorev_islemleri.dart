import 'package:flutter/material.dart';
import '../data/depo_kapsami.dart';
import '../models/gorev.dart';
import '../routes/rotalar.dart';

class GorevIslemleri {
  GorevIslemleri._();
  static void detayaGit(BuildContext context, Gorev gorev) {
    Navigator.pushNamed(context, Rotalar.gorevDetay, arguments: gorev.id);
  }

  static Future<void> yeniGorevEkle(BuildContext context,
      {String? kategoriId}) async {
    final depo = DepoKapsami.oku(context);
    final messenger = ScaffoldMessenger.of(context);
    final yeniGorev = await Navigator.pushNamed<Gorev>(
      context,
      Rotalar.gorevForm,
      arguments: GorevFormArgumanlari(varsayilanKategoriId: kategoriId),
    );
    if (yeniGorev == null) return;
    depo.ekle(yeniGorev);
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text('"${yeniGorev.baslik}" eklendi')));
  }

  static Future<void> duzenle(BuildContext context, Gorev gorev) async {
    final depo = DepoKapsami.oku(context);
    final messenger = ScaffoldMessenger.of(context);
    final guncel = await Navigator.pushNamed<Gorev>(
      context,
      Rotalar.gorevForm,
      arguments: GorevFormArgumanlari(duzenlenecek: gorev),
    );
    if (guncel == null) return;
    depo.guncelle(guncel);
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: Text('Görev güncellendi')));
  }

  static Future<void> sil(BuildContext context, Gorev gorev,
      {bool sayfayiKapat = false}) async {
    final depo = DepoKapsami.oku(context);
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    final onay = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Görev silinsin mi?'),
        content: Text('"${gorev.baslik}" görevi silinecek.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Vazgeç'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFE5484D),
              minimumSize: const Size(88, 44),
            ),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Sil'),
          ),
        ],
      ),
    );
    if (onay != true) return;
    if (sayfayiKapat) navigator.pop();
    final eskiSira = depo.sil(gorev.id);
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('"${gorev.baslik}" silindi'),
          action: SnackBarAction(
            label: 'Geri Al',
            onPressed: () => depo.geriEkle(gorev, eskiSira),
          ),
        ),
      );
  }

  static void secenekleriGoster(BuildContext context, Gorev gorev) {
    final depo = DepoKapsami.oku(context);
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      backgroundColor: Colors.white,
      builder: (sayfaContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
              child: Text(
                gorev.baslik,
                textAlign: TextAlign.center,
                style:
                    const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.visibility_outlined),
              title: const Text('Detayları gör'),
              onTap: () {
                Navigator.pop(sayfaContext);
                detayaGit(context, gorev);
              },
            ),
            ListTile(
              leading: Icon(gorev.tamamlandi
                  ? Icons.undo_rounded
                  : Icons.check_circle_outline_rounded),
              title: Text(gorev.tamamlandi
                  ? 'Tamamlanmadı olarak işaretle'
                  : 'Tamamlandı olarak işaretle'),
              onTap: () {
                Navigator.pop(sayfaContext);
                depo.durumDegistir(gorev.id);
              },
            ),
            ListTile(
              leading: const Icon(Icons.edit_outlined),
              title: const Text('Düzenle'),
              onTap: () {
                Navigator.pop(sayfaContext);
                duzenle(context, gorev);
              },
            ),
            ListTile(
              leading: const Icon(Icons.delete_outline_rounded,
                  color: Color(0xFFE5484D)),
              title:
                  const Text('Sil', style: TextStyle(color: Color(0xFFE5484D))),
              onTap: () {
                Navigator.pop(sayfaContext);
                sil(context, gorev);
              },
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}
