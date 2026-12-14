# Öğrenme Hedefleri – Projedeki Karşılıkları

Bu dosya, eğitim yönergesindeki günlük hedeflerin ve proje çıktılarının uygulamada hangi dosyada karşılandığını gösterir.

## Gün 1 – Flutter'a Giriş

| Hedef | Karşılığı |
|---|---|
| Proje oluşturma ve proje yapısı | Standart Flutter yapısı: `lib/`, `assets/`, `test/`, `pubspec.yaml` |
| Stateless widget | `KategorilerSayfasi`, `GorevKarti`, `IlerlemeKarti`, `GorevDetaySayfasi` |
| Stateful widget | `GorevTakipUygulamasi` (main.dart), `AnaIskelet`, `BugunSayfasi`, `GorevFormSayfasi` |
| İlk “Hello World” uygulaması | `ornekler/merhaba_dunya.dart` |

## Gün 2 – Dart Temelleri ve Temel Widget'lar

| Hedef | Karşılığı |
|---|---|
| Syntax, değişkenler, veri tipleri, fonksiyonlar | `ornekler/dart_temelleri.dart`, `utils/tarih_yardimcisi.dart` |
| List | `Gorev.altGorevler`, `GorevDeposu._gorevler` |
| Set | `Gorev.etiketler` (aynı etiket iki kez eklenemez – `GorevFormSayfasi._etiketEkle`) |
| Map | `Kategoriler._harita`, `GorevDeposu.kategoriSayilari` |
| Null Safety | `String? aciklama`, `String? saat`, `TarihYardimcisi.saatCoz` (null döndürür), `depo.bul()` → `Gorev?` |
| Text, Container, Row, Column | Tüm ekranlar; ör. `ilerleme_karti.dart`, `gorev_karti.dart` |
| Padding, Expanded, Align | `gorev_karti.dart` (Expanded), `ilerleme_cubugu.dart` (Align + FractionallySizedBox), form ekranı |
| Margin | `raporlar_sayfasi.dart` → `_HaftalikGrafik` içindeki `AnimatedContainer(margin: ...)` |
| Card, ListTile | `GorevKarti`, detay sayfasındaki tarih/saat kartı ve `CheckboxListTile` |
| Butonlar | `FilledButton`, `OutlinedButton`, `IconButton`, `TextButton`, `GradyanFab` |

## Gün 3 – Sayfa Mantığı ve Navigasyon

| Hedef | Karşılığı |
|---|---|
| Widget ağacı ve context | `data/depo_kapsami.dart` (`InheritedNotifier`, `dependOnInheritedWidgetOfExactType`) |
| Navigator.push / pop | `Navigator.pushNamed` (`utils/gorev_islemleri.dart`), `Navigator.pop(context, gorev)` (form sayfası) |
| Route, MaterialPageRoute, Named Routes | `routes/rotalar.dart` → `Rotalar.rotaOlustur` + `MaterialApp.onGenerateRoute` |
| Route Arguments | Detay: `String gorevId`; Kategori: `String kategoriId`; Form: `GorevFormArgumanlari` nesnesi |
| Sayfadan geri veri döndürme | Form sayfası oluşturduğu `Gorev` nesnesini `pop` ile döndürür |

## Gün 4 – Listeleme ve JSON Yapısı

| Hedef | Karşılığı |
|---|---|
| JSON mantığı ve model sınıfı | `models/gorev.dart`, `assets/data/gorevler.json` |
| fromJson / toJson | `Gorev.fromJson`, `Gorev.toJson`, `AltGorev.fromJson/toJson`; Raporlar → “Verileri JSON olarak görüntüle” |
| JSON simülasyonundan veri okuma | `GorevDeposu.yukle()` → `rootBundle.loadString` + `jsonDecode` |
| ListView.builder | `BugunSayfasi`, `KategoriGorevleriSayfasi` |
| Image.asset | Kategoriler banner'ı, `BosDurum` görseli |
| Basit arama ve filtreleme | `GorevDeposu.filtrele` (arama + kategori + durum + gün), Türkçe karakter uyumlu arama |

## Gün 5 – Mini Uygulama

| Hedef | Karşılığı |
|---|---|
| Ekran tasarım planı | Bugün → Detay / Form; Kategoriler → Kategori Görevleri → Detay; Raporlar |
| GridView ile kartlar | `KategorilerSayfasi` → `GridView.builder` |
| Detay sayfası | `GorevDetaySayfasi` |
| Basit state güncelleme (sepet simülasyonu) | Tamamla düğmesi, kontrol listesi işaretleme → `GorevDeposu.notifyListeners()` |
| Basit UI teması | `theme/uygulama_temasi.dart` |

## Proje Çıktıları Kontrol Listesi

- [x] Çalışan bir mini uygulama
- [x] Ana sayfa – liste – detay ekran yapısı
- [x] Sayfa geçişleri (Navigator)
- [x] Route Arguments kullanımı
- [x] GridView ile kart tabanlı tasarım
- [x] Basit state güncelleme örneği
- [x] Düzenli proje klasör yapısı
- [x] Asset yönetimi (görseller ve JSON)
