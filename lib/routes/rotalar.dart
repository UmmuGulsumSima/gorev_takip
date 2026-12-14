import 'package:flutter/material.dart';
import '../models/gorev.dart';
import '../screens/ana_iskelet.dart';
import '../screens/gorev_detay_sayfasi.dart';
import '../screens/gorev_form_sayfasi.dart';
import '../screens/kategori_gorevleri_sayfasi.dart';

class GorevFormArgumanlari {
  final Gorev? duzenlenecek;
  final String? varsayilanKategoriId;
  const GorevFormArgumanlari({this.duzenlenecek, this.varsayilanKategoriId});
}

class Rotalar {
  Rotalar._();
  static const String anaSayfa = '/';
  static const String gorevDetay = '/gorev-detay';
  static const String gorevForm = '/gorev-form';
  static const String kategoriGorevleri = '/kategori-gorevleri';
  static Route<dynamic> rotaOlustur(RouteSettings ayarlar) {
    switch (ayarlar.name) {
      case anaSayfa:
        return MaterialPageRoute<void>(
          settings: ayarlar,
          builder: (_) => const AnaIskelet(),
        );
      case gorevDetay:
        final gorevId = ayarlar.arguments as String;
        return MaterialPageRoute<void>(
          settings: ayarlar,
          builder: (_) => GorevDetaySayfasi(gorevId: gorevId),
        );
      case gorevForm:
        final argumanlar = ayarlar.arguments as GorevFormArgumanlari? ??
            const GorevFormArgumanlari();
        return MaterialPageRoute<Gorev>(
          settings: ayarlar,
          fullscreenDialog: true,
          builder: (_) => GorevFormSayfasi(argumanlar: argumanlar),
        );
      case kategoriGorevleri:
        final kategoriId = ayarlar.arguments as String;
        return MaterialPageRoute<void>(
          settings: ayarlar,
          builder: (_) => KategoriGorevleriSayfasi(kategoriId: kategoriId),
        );
      default:
        return MaterialPageRoute<void>(
          settings: ayarlar,
          builder: (_) => Scaffold(
            appBar: AppBar(title: const Text('Sayfa bulunamadı')),
            body:
                Center(child: Text('"${ayarlar.name}" adında bir sayfa yok.')),
          ),
        );
    }
  }
}
