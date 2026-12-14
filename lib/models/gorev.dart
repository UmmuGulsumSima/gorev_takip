import 'package:flutter/material.dart';
import '../utils/tarih_yardimcisi.dart';
import 'kategori.dart';

enum Oncelik {
  yuksek('Yüksek', Color(0xFFE5484D)),
  orta('Orta', Color(0xFFF5A524)),
  dusuk('Düşük', Color(0xFF30A46C));

  const Oncelik(this.etiket, this.renk);
  final String etiket;
  final Color renk;
  static Oncelik metindenBul(String? deger) => Oncelik.values
      .firstWhere((o) => o.name == deger, orElse: () => Oncelik.orta);
}

class AltGorev {
  final String baslik;
  final bool tamamlandi;
  const AltGorev({required this.baslik, this.tamamlandi = false});
  factory AltGorev.fromJson(Map<String, dynamic> json) => AltGorev(
        baslik: json['baslik'] as String,
        tamamlandi: json['tamamlandi'] as bool? ?? false,
      );
  Map<String, dynamic> toJson() => {
        'baslik': baslik,
        'tamamlandi': tamamlandi,
      };
  AltGorev copyWith({String? baslik, bool? tamamlandi}) => AltGorev(
        baslik: baslik ?? this.baslik,
        tamamlandi: tamamlandi ?? this.tamamlandi,
      );
}

class Gorev {
  final String id;
  final String baslik;
  final String? aciklama;
  final String kategoriId;
  final Oncelik oncelik;
  final DateTime tarih;
  final String? saat;
  final bool tamamlandi;
  final List<AltGorev> altGorevler;
  final Set<String> etiketler;
  const Gorev({
    required this.id,
    required this.baslik,
    required this.kategoriId,
    required this.oncelik,
    required this.tarih,
    this.aciklama,
    this.saat,
    this.tamamlandi = false,
    this.altGorevler = const [],
    this.etiketler = const {},
  });
  factory Gorev.fromJson(Map<String, dynamic> json) {
    final DateTime tarih;
    final tarihMetni = json['tarih'] as String?;
    if (tarihMetni != null) {
      tarih = DateTime.parse(tarihMetni);
    } else {
      final fark = (json['gun_farki'] as num?)?.toInt() ?? 0;
      tarih = TarihYardimcisi.gunBasi(DateTime.now()).add(Duration(days: fark));
    }
    return Gorev(
      id: json['id'].toString(),
      baslik: json['baslik'] as String,
      aciklama: json['aciklama'] as String?,
      kategoriId: json['kategori'] as String? ?? 'kisisel',
      oncelik: Oncelik.metindenBul(json['oncelik'] as String?),
      tarih: tarih,
      saat: json['saat'] as String?,
      tamamlandi: json['tamamlandi'] as bool? ?? false,
      altGorevler: (json['alt_gorevler'] as List<dynamic>? ?? [])
          .map((e) => AltGorev.fromJson(e as Map<String, dynamic>))
          .toList(),
      etiketler: (json['etiketler'] as List<dynamic>? ?? [])
          .map((e) => e.toString())
          .toSet(),
    );
  }
  Map<String, dynamic> toJson() => {
        'id': id,
        'baslik': baslik,
        if (aciklama != null) 'aciklama': aciklama,
        'kategori': kategoriId,
        'oncelik': oncelik.name,
        'tarih': TarihYardimcisi.isoGun(tarih),
        if (saat != null) 'saat': saat,
        'tamamlandi': tamamlandi,
        'alt_gorevler': altGorevler.map((a) => a.toJson()).toList(),
        'etiketler': etiketler.toList(),
      };
  Gorev copyWith({
    String? baslik,
    String? aciklama,
    String? kategoriId,
    Oncelik? oncelik,
    DateTime? tarih,
    String? saat,
    bool saatiKaldir = false,
    bool? tamamlandi,
    List<AltGorev>? altGorevler,
    Set<String>? etiketler,
  }) {
    return Gorev(
      id: id,
      baslik: baslik ?? this.baslik,
      aciklama: aciklama ?? this.aciklama,
      kategoriId: kategoriId ?? this.kategoriId,
      oncelik: oncelik ?? this.oncelik,
      tarih: tarih ?? this.tarih,
      saat: saatiKaldir ? null : (saat ?? this.saat),
      tamamlandi: tamamlandi ?? this.tamamlandi,
      altGorevler: altGorevler ?? this.altGorevler,
      etiketler: etiketler ?? this.etiketler,
    );
  }

  Kategori get kategori => Kategoriler.bul(kategoriId);
  int get tamamlananAltGorevSayisi =>
      altGorevler.where((a) => a.tamamlandi).length;
  double get ilerleme {
    if (altGorevler.isEmpty) return tamamlandi ? 1 : 0;
    return tamamlananAltGorevSayisi / altGorevler.length;
  }

  int get siralamaDakikasi {
    final s = TarihYardimcisi.saatCoz(saat);
    return s == null ? 24 * 60 : s.hour * 60 + s.minute;
  }
}
