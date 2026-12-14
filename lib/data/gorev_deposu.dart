import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' show rootBundle;
import '../models/gorev.dart';
import '../utils/tarih_yardimcisi.dart';

enum DurumFiltresi {
  tumu('Tümü'),
  bekleyen('Bekleyen'),
  tamamlanan('Tamamlanan');

  const DurumFiltresi(this.etiket);
  final String etiket;
}

class GorevDeposu extends ChangeNotifier {
  static const String veriYolu = 'assets/data/gorevler.json';
  final List<Gorev> _gorevler = [];
  bool _yukleniyor = true;
  String? _hata;
  List<Gorev> get gorevler => List.unmodifiable(_gorevler);
  bool get yukleniyor => _yukleniyor;
  String? get hata => _hata;
  Future<void> yukle() async {
    _yukleniyor = true;
    notifyListeners();
    try {
      final metin = await rootBundle.loadString(veriYolu);
      final veri = jsonDecode(metin) as Map<String, dynamic>;
      final liste = veri['gorevler'] as List<dynamic>;
      _gorevler
        ..clear()
        ..addAll(liste.map((e) => Gorev.fromJson(e as Map<String, dynamic>)));
      _hata = null;
    } catch (e) {
      _hata = 'Görevler yüklenemedi: $e';
    } finally {
      _yukleniyor = false;
      notifyListeners();
    }
  }

  void listeyiAyarla(List<Gorev> gorevler) {
    _gorevler
      ..clear()
      ..addAll(gorevler);
    _yukleniyor = false;
    _hata = null;
    notifyListeners();
  }

  Gorev? bul(String id) {
    for (final g in _gorevler) {
      if (g.id == id) return g;
    }
    return null;
  }

  List<Gorev> filtrele({
    DateTime? gun,
    String? kategoriId,
    String arama = '',
    DurumFiltresi durum = DurumFiltresi.tumu,
  }) {
    final aranan = aramaIcinNormallestir(arama);
    final sonuc = _gorevler.where((g) {
      if (gun != null && !TarihYardimcisi.ayniGun(g.tarih, gun)) return false;
      if (kategoriId != null && g.kategoriId != kategoriId) return false;
      if (durum == DurumFiltresi.bekleyen && g.tamamlandi) return false;
      if (durum == DurumFiltresi.tamamlanan && !g.tamamlandi) return false;
      if (aranan.isNotEmpty) {
        final metin = aramaIcinNormallestir(
            '${g.baslik} ${g.aciklama ?? ''} ${g.etiketler.join(' ')}');
        if (!metin.contains(aranan)) return false;
      }
      return true;
    }).toList();
    sonuc.sort(_karsilastir);
    return sonuc;
  }

  static int _karsilastir(Gorev a, Gorev b) {
    final tarih = TarihYardimcisi.gunBasi(a.tarih)
        .compareTo(TarihYardimcisi.gunBasi(b.tarih));
    if (tarih != 0) return tarih;
    if (a.tamamlandi != b.tamamlandi) return a.tamamlandi ? 1 : -1;
    final saat = a.siralamaDakikasi.compareTo(b.siralamaDakikasi);
    if (saat != 0) return saat;
    return a.oncelik.index.compareTo(b.oncelik.index);
  }

  Map<String, int> kategoriSayilari(List<Gorev> liste) {
    final sayilar = <String, int>{};
    for (final g in liste) {
      sayilar[g.kategoriId] = (sayilar[g.kategoriId] ?? 0) + 1;
    }
    return sayilar;
  }

  void ekle(Gorev gorev) {
    _gorevler.add(gorev);
    notifyListeners();
  }

  void guncelle(Gorev gorev) {
    final i = _gorevler.indexWhere((g) => g.id == gorev.id);
    if (i == -1) return;
    _gorevler[i] = gorev;
    notifyListeners();
  }

  int sil(String id) {
    final i = _gorevler.indexWhere((g) => g.id == id);
    if (i == -1) return -1;
    _gorevler.removeAt(i);
    notifyListeners();
    return i;
  }

  void geriEkle(Gorev gorev, int index) {
    if (index < 0 || index > _gorevler.length) {
      _gorevler.add(gorev);
    } else {
      _gorevler.insert(index, gorev);
    }
    notifyListeners();
  }

  void durumDegistir(String id) {
    final gorev = bul(id);
    if (gorev == null) return;
    final yeniDurum = !gorev.tamamlandi;
    guncelle(gorev.copyWith(
      tamamlandi: yeniDurum,
      altGorevler: gorev.altGorevler
          .map((a) => a.copyWith(tamamlandi: yeniDurum))
          .toList(),
    ));
  }

  void altGorevDegistir(String gorevId, int index) {
    final gorev = bul(gorevId);
    if (gorev == null || index < 0 || index >= gorev.altGorevler.length) return;
    final yeniListe = [...gorev.altGorevler];
    yeniListe[index] =
        yeniListe[index].copyWith(tamamlandi: !yeniListe[index].tamamlandi);
    final hepsiBitti = yeniListe.every((a) => a.tamamlandi);
    guncelle(gorev.copyWith(altGorevler: yeniListe, tamamlandi: hepsiBitti));
  }

  String jsonOlarakDisaAktar() {
    const kodlayici = JsonEncoder.withIndent('  ');
    return kodlayici
        .convert({'gorevler': _gorevler.map((g) => g.toJson()).toList()});
  }
}
