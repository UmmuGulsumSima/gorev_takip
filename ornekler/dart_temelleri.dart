import 'dart:io';

void main() {
  const String uygulamaAdi = 'Görev Takip';
  const int gorevSayisi = 4;
  const double tamamlanmaOrani = 0.5;
  const bool aktif = true;
  const String otomatikTip = 'Tipi String olarak çıkarılır';
  stdout.writeln(
      '$uygulamaAdi | $gorevSayisi görev | %${(tamamlanmaOrani * 100).round()} | aktif: $aktif');
  stdout.writeln(otomatikTip);
  stdout.writeln(selamla('Ayşe'));
  stdout.writeln(selamla('Mehmet', saat: 20));
  final List<String> gorevler = ['Su iç', 'Egzersiz', 'Kitap oku'];
  gorevler.add('Yürüyüş');
  final Set<String> etiketler = {'sabah', 'alışkanlık'};
  final eklendiMi = etiketler.add('sabah');
  stdout.writeln('Etiket eklendi mi? $eklendiMi -> $etiketler');
  final Map<String, int> kategoriSayilari = {'Spor': 2, 'Sağlık': 1, 'İş': 1};
  kategoriSayilari['Eğitim'] = 3;
  kategoriSayilari.forEach(
      (kategori, sayi) => stdout.writeln('$kategori: $sayi'));
  final uzunlar =
      gorevler.where((g) => g.length > 6).map((g) => g.toUpperCase()).toList();
  stdout.writeln('Uzun görevler: $uzunlar');
}

String selamla(String isim, {int saat = 9}) {
  final selam =
      saat < 12 ? 'Günaydın' : (saat < 18 ? 'İyi günler' : 'İyi akşamlar');
  return '$selam, $isim!';
}
