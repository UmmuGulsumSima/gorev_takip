# Teslim Kılavuzu

Yönergeye göre GitHub URL'i veya ekran görüntüleri eksik olan proje **teslim edilmiş sayılmaz**. Aşağıdaki adımları sırayla tamamlayın.

## 1. Uygulamayı çalıştırıp doğrulayın

```bash
flutter create . --project-name gorev_takip --platforms=android,ios   # android/ios klasörleri yoksa
flutter pub get
flutter analyze
flutter test
flutter run
```

## 2. Ekran görüntülerini alın

Görüntüleri `screenshots/` klasörüne README'de kullanılan **aynı adlarla** kaydedin:

| Dosya adı | Ekran |
|---|---|
| `01_bugun.png` | Bugün sekmesi (ilerleme kartı ve görev listesi görünür) |
| `02_kategoriler.png` | Kategoriler sekmesi (banner ve GridView) |
| `03_kategori_gorevleri.png` | Bir kategori kartına dokunduktan sonra açılan liste |
| `04_gorev_detay.png` | “Pazar araştırması raporunu incele” görevinin detayı (kontrol listesi) |
| `05_yeni_gorev.png` | + butonuyla açılan form |
| `06_raporlar.png` | Raporlar sekmesi |

Ekran görüntüsü alma yolları:

- **Komut satırı (uygulama `flutter run` ile çalışırken, yeni bir terminalde):**
  ```bash
  flutter screenshot --out=screenshots/01_bugun.png
  ```
- **adb ile:**
  ```bash
  adb exec-out screencap -p > screenshots/01_bugun.png
  ```
- **Android emülatörü:** sağdaki araç çubuğunda kamera simgesi (dosyayı sonra `screenshots/` içine taşıyın).

## 3. GitHub'a yükleyin (repository public olmalı)

1. GitHub'da `gorev_takip` adında **Public** bir repository oluşturun (README eklemeden).
2. Proje klasöründe:
   ```bash
   git init
   git add .
   git commit -m "Görev Takip uygulaması - ilk sürüm"
   git branch -M main
   git remote add origin https://github.com/<kullanici-adiniz>/gorev_takip.git
   git push -u origin main
   ```
3. README'deki “Kullanılan Flutter Sürümü” satırını kendi `flutter --version` çıktınızla güncelleyip tekrar `git commit` ve `git push` yapın.

## 4. Son kontrol

- [ ] Repository public
- [ ] README: proje adı, kısa açıklama, Flutter sürümü, çalıştırma adımları
- [ ] `screenshots/` klasöründe 6 görüntü var ve README'de görünüyor
- [ ] Proje temiz bir klonda `flutter pub get` + `flutter run` ile çalışıyor
- [ ] Repository URL'i eğitmene iletildi
