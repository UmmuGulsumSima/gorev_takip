import 'package:flutter/material.dart';

class TarihYardimcisi {
  TarihYardimcisi._();
  static const List<String> aylar = [
    'Ocak',
    'Şubat',
    'Mart',
    'Nisan',
    'Mayıs',
    'Haziran',
    'Temmuz',
    'Ağustos',
    'Eylül',
    'Ekim',
    'Kasım',
    'Aralık',
  ];
  static const List<String> kisaAylar = [
    'Oca',
    'Şub',
    'Mar',
    'Nis',
    'May',
    'Haz',
    'Tem',
    'Ağu',
    'Eyl',
    'Eki',
    'Kas',
    'Ara',
  ];
  static const List<String> gunler = [
    'Pazartesi',
    'Salı',
    'Çarşamba',
    'Perşembe',
    'Cuma',
    'Cumartesi',
    'Pazar',
  ];
  static const List<String> kisaGunler = [
    'Pzt',
    'Sal',
    'Çar',
    'Per',
    'Cum',
    'Cmt',
    'Paz'
  ];
  static DateTime gunBasi(DateTime t) => DateTime(t.year, t.month, t.day);
  static bool ayniGun(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;
  static int gunFarki(DateTime a, DateTime b) =>
      (gunBasi(b).difference(gunBasi(a)).inHours / 24).round();
  static String baslikTarihi(DateTime t) =>
      '${gunler[t.weekday - 1]}, ${t.day} ${aylar[t.month - 1]}';
  static String uzunTarih(DateTime t) =>
      '${t.day} ${aylar[t.month - 1]} ${t.year}, ${gunler[t.weekday - 1]}';
  static String goreliTarih(DateTime t) {
    final fark = gunFarki(DateTime.now(), t);
    switch (fark) {
      case 0:
        return 'Bugün';
      case 1:
        return 'Yarın';
      case -1:
        return 'Dün';
      default:
        return '${t.day} ${kisaAylar[t.month - 1]}';
    }
  }

  static String isoGun(DateTime t) =>
      '${t.year.toString().padLeft(4, '0')}-${_iki(t.month)}-${_iki(t.day)}';
  static String saatMetni(TimeOfDay s) => '${_iki(s.hour)}:${_iki(s.minute)}';
  static TimeOfDay? saatCoz(String? metin) {
    if (metin == null) return null;
    final parcalar = metin.split(':');
    if (parcalar.length != 2) return null;
    final saat = int.tryParse(parcalar[0]);
    final dakika = int.tryParse(parcalar[1]);
    if (saat == null || dakika == null) return null;
    return TimeOfDay(hour: saat, minute: dakika);
  }

  static String selamlama(DateTime t) {
    if (t.hour < 6) return 'İyi geceler';
    if (t.hour < 12) return 'Günaydın';
    if (t.hour < 18) return 'İyi günler';
    return 'İyi akşamlar';
  }

  static String _iki(int sayi) => sayi.toString().padLeft(2, '0');
}

String aramaIcinNormallestir(String metin) =>
    metin.replaceAll('I', 'ı').replaceAll('İ', 'i').toLowerCase().trim();
