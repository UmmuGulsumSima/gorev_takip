# Görev Takip – Flutter Mini Uygulama

**GitHub Repository:** https://github.com/UmmuGulsumSima/gorev_takip

Flutter eğitim haftası kapsamında geliştirilen, **tamamen Türkçe** arayüze sahip bir günlük görev takip uygulaması.
Eğitim yönergesindeki **Mini Katalog Uygulaması** örnek projesinin yapısı temel alınmıştır: ürünlerin yerini görevler, ürün kategorilerinin yerini görev kategorileri, sepete ekleme işleminin yerini görevi tamamlama işlemi almıştır.

## Kısa Açıklama

Kullanıcı günün görevlerini ilerleme kartı ile takip eder, görevleri kategoriye ve duruma göre filtreler, arama yapar, yeni görev ekler, görevleri düzenler veya siler. Görevler `assets/data/gorevler.json` dosyasından okunur (JSON simülasyonu), model sınıfına `fromJson` ile dönüştürülür ve uygulama açık kaldığı sürece bellekte güncellenir.

| Mini Katalog (örnek proje) | Görev Takip (bu proje) |
|---|---|
| Discover ekranı + banner + ürün GridView | Kategoriler ekranı + banner + kategori GridView |
| Ürün listesi | Bugünün görevleri (`ListView.builder`) |
| Ürün detayı | Görev detayı (kontrol listesi, etiketler) |
| Sepete ekle (state güncelleme) | Tamamlandı olarak işaretle (state güncelleme) |
| Sepet ekranı | Raporlar ekranı (özet ve dağılımlar) |

## Kullanılan Flutter Sürümü

- **Flutter:** 3.38.5 (stable kanal)
- **Dart:** 3.6 ve üzeri
- **Paketler:** Yalnızca `material.dart` (ekstra paket kullanılmamıştır)

> Bu proje ortamında doğrulanan sürüm: **Flutter 3.38.5 • Dart 3.10.4**.

## Çalıştırma Adımları

1. Flutter SDK, VS Code (Flutter eklentisi) ve Android Studio (emülatör için) kurulu olmalıdır. Kurulumu doğrulayın:
   ```bash
   flutter doctor
   ```
2. Depoyu klonlayın ve klasöre girin:
   ```bash
   git clone https://github.com/UmmuGulsumSima/gorev_takip.git
   cd gorev_takip
   ```
3. (Yalnızca `android/` ve `ios/` klasörleri yoksa) platform dosyalarını oluşturun. Bu komut `lib/` altındaki mevcut dosyaları değiştirmez:
   ```bash
   flutter create . --project-name gorev_takip --platforms=android,ios
   ```
4. Bağımlılıkları yükleyin:
   ```bash
   flutter pub get
   ```
5. Bir Android emülatörü açın (Android Studio → Device Manager) veya fiziksel cihaz bağlayın, ardından çalıştırın:
   ```bash
   flutter run
   ```
6. (İsteğe bağlı) Testleri ve kod analizini çalıştırın:
   ```bash
   flutter test
   flutter analyze
   ```

Ek örnekler:
- Gün 1 “Merhaba Dünya” uygulaması: `flutter run -t ornekler/merhaba_dunya.dart`
- Gün 2 Dart temelleri: `dart run ornekler/dart_temelleri.dart`

## Ekran Görüntüleri

| Bugün | Kategoriler | Kategori Görevleri |
|---|---|---|
| ![Bugün](screenshots/01_bugun.png) | ![Kategoriler](screenshots/02_kategoriler.png) | ![Kategori görevleri](screenshots/03_kategori_gorevleri.png) |

| Görev Detayı | Yeni Görev | Raporlar |
|---|---|---|
| ![Görev detayı](screenshots/04_gorev_detay.png) | ![Görev detayı 2](screenshots/05_gorev_detay.png) | ![Raporlar](screenshots/06_raporlar.png) |

## Özellikler

- **Bugün ekranı:** selamlama, Türkçe tarih, animasyonlu ilerleme kartı, arama kutusu, kategori çipleri, durum filtresi (Tümü / Bekleyen / Tamamlanan)
- **Görev kartı:** tek dokunuşla tamamlama, uzun basınca seçenek menüsü (detay, tamamla, düzenle, sil), öncelik çizgisi
- **Kategoriler ekranı:** `Image.asset` banner ve `GridView` ile kategori kartları
- **Görev detayı:** kategori ve öncelik rozetleri, tarih ve saat bilgisi, etiketler, işaretlenebilir kontrol listesi
- **Yeni görev / düzenleme formu:** doğrulama (validator), 14 günlük tarih şeridi, saat seçici, kategori ve öncelik seçimi, alt görev ve etiket ekleme
- **Silme:** onay penceresi ve “Geri Al” seçeneği
- **Raporlar:** özet sayılar, kategori ilerlemeleri, öncelik dağılımı, 7 günlük yoğunluk grafiği, verileri JSON olarak görüntüleme (`toJson`)

## Proje Klasör Yapısı

```
gorev_takip/
├── assets/
│   ├── data/gorevler.json        # JSON veri simülasyonu
│   └── images/                   # banner.png, bos_liste.png
├── lib/
│   ├── main.dart                 # Uygulama girişi, tema, onGenerateRoute
│   ├── data/
│   │   ├── gorev_deposu.dart     # JSON okuma, filtreleme, state güncelleme (ChangeNotifier)
│   │   └── depo_kapsami.dart     # Depoyu widget ağacına taşıyan InheritedNotifier
│   ├── models/
│   │   ├── gorev.dart            # Gorev, AltGorev, Oncelik (fromJson / toJson)
│   │   └── kategori.dart         # Kategori modeli ve sabit liste
│   ├── routes/rotalar.dart       # Named Routes ve Route Arguments
│   ├── screens/                  # Sayfalar
│   │   ├── ana_iskelet.dart      # Alt gezinme çubuğu
│   │   ├── bugun_sayfasi.dart
│   │   ├── kategoriler_sayfasi.dart
│   │   ├── kategori_gorevleri_sayfasi.dart
│   │   ├── gorev_detay_sayfasi.dart
│   │   ├── gorev_form_sayfasi.dart
│   │   └── raporlar_sayfasi.dart
│   ├── theme/uygulama_temasi.dart
│   ├── utils/                    # Tarih yardımcıları, ortak görev işlemleri
│   └── widgets/                  # Tekrar kullanılabilir bileşenler
├── ornekler/                     # Gün 1 ve Gün 2 örnek dosyaları
├── screenshots/                  # Teslim ekran görüntüleri
├── test/widget_test.dart         # Model, depo ve widget testleri
└── docs/                         # Öğrenme hedefleri eşleştirmesi ve teslim kılavuzu
```

## Öğrenme Hedefleri

Eğitim yönergesindeki her hedefin projede nerede karşılandığı [docs/OGRENME_HEDEFLERI.md](docs/OGRENME_HEDEFLERI.md) dosyasında listelenmiştir.

## Veri Kaynağı Notu

Uygulamadaki görev verileri eğitim ve demo amaçlıdır; gerçek bir hizmeti temsil etmez. Yönergede önerilen API'ler yerine, internet bağlantısı gerektirmemesi ve ekstra paket kullanılmaması için JSON verisi `assets` içinden okunmaktadır. Görsel dosyaları bu proje için özel olarak hazırlanmıştır.
