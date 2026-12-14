# Gorev Takip Uygulaması - Yazılım Mühendisliği Dokümantasyonu

## 1. Proje Ozeti

Gorev Takip, gunluk gorevleri kategorilere, tarihe, oncelige ve durumlara gore yoneten tamamen Turkce bir mobil ve web uygulamasidir. Mini Katalog uygulama yapisi temel alinmistir.

### 1.1 Hedefler

- Gunluk gorevleri listelemek ve takip etmek
- Gorev eklemek, duzenlemek, tamamlamak ve silmek
- Gorevleri kategori, durum ve anahtar kelimeye gore filtrelemek
- Alt gorevleri takip etmek
- Kategori ve oncelik dagilimlarini raporlamak
- Gorev verilerini JSON kaynagindan okumak
- Uygulamayi Android, Chrome ve Windows hedeflerinde calistirmak

### 1.2 Kullanilan Teknolojiler


|---|---|
| Flutter | 3.38.5 |
| Dart | 3.10.4 |
| Android Gradle Plugin | 8.11.1 |
| Gradle | 8.14 |
| Kotlin Android Plugin | 2.2.20 |
| Java/JDK | Microsoft OpenJDK 17 |
| Android SDK | Platform 36, Build Tools 35 |
| Durum yonetimi | ChangeNotifier ve InheritedNotifier |
| Paketler | Harici Flutter paketi yok; sadece Flutter SDK |
| Arayuz | Material ve material.dart |
| Veri kaynagi | assets/data/gorevler.json |

## 2. Gereksinim Analizi

### 2.1 Fonksiyonel Gereksinimler

| Kod | Gereksinim |
|---|---|
| FR-01 | Kullanici gorevleri gorebilir |
| FR-02 | Kullanici yeni gorev olusturabilir |
| FR-03 | Kullanici mevcut gorevi duzenleyebilir |
| FR-04 | Kullanici gorevi silebilir ve silme islemini geri alabilir |
| FR-05 | Kullanici gorev tamamlanma durumunu degistirebilir |
| FR-06 | Kullanici alt gorevleri isaretleyebilir |
| FR-07 | Kullanici gorevleri baslik, aciklama veya etikete gore arayabilir |
| FR-08 | Kullanici kategori ve durum filtrelerini kullanabilir |
| FR-09 | Kullanici gorev raporlarini inceleyebilir |
| FR-10 | Kullanici gorev verilerini JSON olarak inceleyebilir |

### 2.2 Fonksiyonel Olmayan Gereksinimler

- Arayuz Turkce olmalidir
- Uygulama calistigi surece veri bellekte tutulmalidir
- Harici API veya servis gerektirmemelidir
- Mobil ve web cihazlari ile uyumlu olmalidir
- Uygulama kaynak kodunda gereksiz yorum satirlari bulunmamali
- Gorevler JSON dosyasindan yuklenmelidir

## 3. Sistem Analizi ve Tasarimi

### 3.1 Mimari

Uygulama katmanli bir yapida tasarlanmistir:

1. Sunum katmani: screens ve widgets
2. Rota katmani: routes/rotalar.dart
3. Durum katmani: data/gorev_deposu.dart
4. Veri modeli katmani: models/gorev.dart ve models/kategori.dart
5. Yardimci katman: utils
6. Tema katmani: theme/uygulama_temasi.dart
7. Veri katmani: assets/data/gorevler.json

GorevDeposu ChangeNotifier sinifidir. DepoKapsami, InheritedNotifier kullanarak deposu tum widget agacina tasir. Veri degistiginde listeniciler bildirilir ve bagimli ekranlar yeniden cizilir.

### 3.2 Veri Modeli

Gorev modelinde temel alanlar asagidadir:

- id
- baslik
- aciklama
- kategoriId
- tarih
- saat
- oncelik
- etiketler
- altGorevler
- tamamlandi

Alt gorev modeli id, baslik ve tamamlandi alanlarini tutar. Gorev fromJson ve toJson metodlariyla JSON ile model arasinda donusum saglar.

### 3.3 Klasor Yapisi

```text
gorev_takip/
├── android/
├── assets/
│   ├── data/gorevler.json
│   └── images/
├── docs/
├── lib/
│   ├── data/
│   ├── models/
│   ├── routes/
│   ├── screens/
│   ├── theme/
│   ├── utils/
│   └── widgets/
├── test/
└── web/
```

## 4. Sayfa Tasarimi ve Geçisler

### 4.1 Ana Iskelet

Ana iskelet, alt gezinme cubugu ile uc ana sekme tutar:

- Bugun
- Kategoriler
- Raporlar

Sekmeler IndexedStack ile degistirilir. Bu sayede sayfa gecislerinde arama ve filtre durumu korunur. Raporlar sekmesinde ekleme butonu gizlenir.

### 4.2 Rota Tablosu

| Rota | Ekran | Alinan Arguman | Cikis Verisi |
|---|---|---|---|
| / | AnaIskelet | Yok | Yok |
| /gorev-detay | GorevDetaySayfasi | gorevId | Yok |
| /gorev-form | GorevFormSayfasi | GorevFormArgumanlari | Gorev |
| /kategori-gorevleri | KategoriGorevleriSayfasi | kategoriId | Yok |
| Varsayilan | Sayfa bulunamadi | Yok | Yok |

### 4.3 Sayfa Gecisleri

1. Kategori kartina dokunuldugunda kategoriId, /kategori-gorevleri rotasina gonderilir.
2. Gorev kartina dokunuldugunda gorevin id'si /gorev-detay rotasina gonderilir.
3. Yeni gorev butonu /gorev-form rotasini varsayilan GorevFormArgumanlari ile acar.
4. Duzenle butonu /gorev-form rotasina duzenlenecek gorevi gonderir.
5. Gorev formu kapatilirken olusturulan veya guncellenen Gorev nesnesi Navigator.pop ile onceki ekrana geri gonderilir.
6. Alt gezinme cubugu sekmeler arasinda IndexedStack kullanarak gecis yapar.

### 4.4 Islev Akislari

#### Gorev Ekleme

1. GorevIslemleri yeni gorev formunu acar.
2. Formu doldurur ve validator kontrollerini gecirir.
3. Gorev nesnesi olusturulur.
4. GorevDeposu.ekle metodu cagrilir.
5. ChangeNotifier dinleyicilere haber verir.
6. Ilgili ekran yeniden cizilir.

#### Gorev Tamamlama

1. Gorev kartindaki tamamlama butonu veya alt gorev isaretleme kontrolu kullanilir.
2. GorevDeposu durumDegistir veya altGorevDegistir metodunu cagirir.
3. Gorev modeli yeni durumda kopyalanir.
4. Ekran, depo bildirimini takip ederek guncellenir.

#### Gorev Silme

1. Kullanici silme islemini secmezden once onay diyalogu gorur.
2. GorevDeposu.sil eski indeksini geri doner.
3. Silinen gorev yerine SnackBar Geri Al aksiyonu olusturulur.
4. Geri Al secilirse GorevDeposu.geriEkle eski konuma gorevi ekler.

## 5. Uygulama Gelistirme Asamalari

### 5.1 Proje Olusturma

- Flutter stable SDK kullanildi
- pubspec.yaml dosyasina uygulama bilgileri ve asset dizinleri tanimlandi
- Harici paket kurulmadigi icin paket bagimliligi flutter ve flutter_test ile sinirli tutuldu

### 5.2 Veri Katmani

- Gorev, AltGorev, Oncelik ve Kategori modelleri olusturuldu
- assets/data/gorevler.json kaynagi tanimlandi
- JSON verisi rootBundle ile yuklendi
- Veriler uygulama acikken bellekte tutuldu

### 5.3 Arayuz Gelistirme

- Ana iskelet olusturuldu
- Bugun, Kategoriler, Raporlar ve gorev ekranlari tasarlandi
- Ortak kart, cipi, ilerleme cubugu, rozet ve bos durum widgetlari olusturuldu
- Rapor ekranina ozet sayilar, kategori dagilimi, oncelik dagilimi ve 7 gunluk grafik eklendi

### 5.4 Platform Desteği

- Web platform dosyalari olusturuldu
- Android platform dosyalari olusturuldu
- Android JDK ayari Java 17 olarak yapildi
- Gradle belleği bu bilgisayarin 6 GB belleğine uygun 1 GB olarak indirildi
- Türkçe karakter içeren Windows yolundan kaynaklanan Android build problemi icin
  android.overridePathCheck ayari eklendi
- Guvenilir Android derlemesi icin proje C:\src\gorev_takip ASCII yoluna kopyalanmistir

### 5.5 Kod Temizligi

- lib, test ve ornekler altindaki Dart dosyalarindaki yorum satirlari kaldirildi
- Dart dosyalari dart format komutuyla biçimlendirildi
- Yorum arama kontrolu sonucunda hedef klasörlerde yorum kalmadigi dogrulanmistir

## 6. Test Sureci

### 6.1 Yapilan Kontroller

- Widget test dosyasi incelendi ve formatter uygulandı
- flutter analyze calistirildi
- Uygulama kodunda derleme hatasi bildiren issue bulunmadı
- Analiz sonucunda ornekler/dart_temelleri.dart dosyasinda print ve style uyarilari gorundu
- flutter pub get ile bagimliliklar cozuldu

### 6.2 Yapilmasi Onerilen Testler

- GorevDeposu ilk JSON yukleme testi
- Gorev ekleme ve guncelleme testi
- Gorev silme ve geri alma testi
- Alt gorev tamamlaninca ust gorevin durumunun degismesinin testi
- Kategori, tarih ve durum filtrelerinin testi
- fromJson ve toJson donusumlerinin testi
- Yeni gorev formu validator testleri
- Sayfa rotalarinin dogru argumanla acilmasinin testi

## 7. Calistirma ve Dagitim

### 7.1 Gerekli Ortam

- Flutter 3.38.5 veya uyumlu stable surum
- Dart 3.6 veya daha yeni
- Java 17
- Android Studio veya Android SDK
- Android cihaz veya emulator
- Chrome web acildiginda tarayici

### 7.2 Calistirma Komutlari

```powershell
flutter pub get
flutter run
flutter run -d chrome
flutter run -d emulator-5554
flutter test
flutter analyze
```

### 7.3 Android APK Derleme

```powershell
cd C:\src\gorev_takip
$env:JAVA_HOME="C:\Program Files\Microsoft\jdk-17.0.21.103-hotspot"
$env:PATH="$env:JAVA_HOME\bin;$env:PATH"
.\android\gradlew.bat -p android assembleDebug
```

Çıktı hedefi:

```text
build/app/outputs/flutter-apk/app-debug.apk
```

## 8. Surum ve Bagimlilik Bilgileri

- Uygulama surumu: 1.0.0+1
- Flutter SDK: 3.38.5
- Dart SDK: 3.10.4
- Android namespace: com.example.gorev_takip
- Android compile SDK: Flutter SDK tarafindan belirlenen surum
- Gradle: 8.14
- Android Gradle Plugin: 8.11.1
- Kotlin Android Plugin: 2.2.20

## 9. Teknik Kararlar

### 9.1 Neden Ek Paket Kullanilmadi

Egitim kurallari geregi temel Material ve Flutter paketleri disinda ek paket kullanilmadi. JSON, MaterialWidget ve ChangeNotifier gibi Flutter araclariyla ana islevler saglandi.

### 9.2 Neden JSON Kullanildi

Backend ve internet baglantisi gerektirmemesi icin gorev verileri assets klasorunden okunmustur. Uygulama acik kaldigi surece veriler depoda tutulur.

### 9.3 Neden InheritedNotifier Kullanildi

GorevDeposu uygulama genelinde tek depo olarak tutulmus, DepoKapsami araciligiyla tum ekrana dagitilmistir. Widgetlar context uzerinden depo degerini okuyabilir ve degisiklerden haberdar olabilir.

### 9.4 Turkce Klasor Yolunun Android Etkisi

Windows'taki Masaüstü yolu Turkce karakter ve Unicode yolu icerdigi icin Flutter shader derlemesinde dosya yazma sorunu olustu. Gelistirme icin ASCII karakter iceren C:\src\gorev_takip kopyasi kullanildi.

## 10. Bakim ve Gelistirme Onerileri

- Uygulama id'si com.example yerine benzersiz bir paket adi ile degistirilmelidir
- Release derlemesi icin kendine ait imza anahtari olusturulmalidir
- JSON verileri kalici depolamaya baglanabilir
- SharedPreferences veya isLevel database benzeri kalici depolama eklenebilir
- Remote API desteklenmek istenirse repository katmani ayrilmalidir
- Unit, widget ve integration test kapsamı artirilmalidir
- Flutter stable surumu yeni surumlere gore duzenli guncellenmelidir
- Ornekler klasorunde code style uyarilari temizlenmelidir
