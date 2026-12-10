# Minik Blok

5 yaş için blok yerleştirme oyunu. İnternetsiz çalışan Android uygulaması; reklam yok, veri toplamaz.

## APK alma
- **Windows, en kolayı:** Android Studio kuruluysa `APK-YAP.bat` dosyasına çift tıklayın. `MinikBlok.apk` bu klasörde oluşur.
- **Android Studio:** Bu klasörü açın, eşitleme bitince Build > Build App Bundle(s) / APK(s) > Build APK(s).
  Dosya: `app/build/outputs/apk/debug/app-debug.apk`
- **GitHub:** Klasörün içindekileri bir depoya gönderin. Actions sekmesindeki "APK" işi bitince `MinikBlok-apk` dosyasını indirin.

APK'yı telefona atıp açın, "bilinmeyen kaynaklardan yükleme" iznini verin. Android 8.0 ve üstü gerekir.

## Değiştirme
- Oyun: `src/index.src.html`. Değişiklikten sonra `python3 build_html.py` çalıştırın.
- Uygulama adı: `app/src/main/res/values/strings.xml`
- Simge: `app/src/main/res/drawable/ikon_on.xml`

## Google Play
`app/deneme.keystore` yalnızca deneme içindir. Play için kendi imza anahtarınızı oluşturun ve AAB üretin.

Hayvan sesleri: Freesound.org, CC0. Liste: `src/ses/KAYNAK.md`.

Yazı tipi: Baloo 2, SIL Open Font License 1.1 (`src/font/LICENSE`).
