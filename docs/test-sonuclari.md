# Doku · Test sonuçları

## Ortam

- Flutter 3.35.7 stable, Dart 3.9.2
- Windows, Android Studio'nun Java 21 çalışma ortamı
- Gradle 8.14, Android NDK 27.0.12077973
- Android emülatörü: Android 17 / API 37, 1080 × 2400

## Birim ve widget testleri

`flutter test` ile altı test başarılı tamamlandı:

1. Sekiz ürünün benzersiz kimlikleri, pozitif fiyatları, görsel dosyaları ve JSON dönüşümleri.
2. Aynı ürünün birleştirilmesi, adet artırma/azaltma, kaldırma ve sepet toplamı.
3. Türkçe karakterlerle arama ve Türk lirası biçimlendirmesi.
4. Kategori filtresi ve azalan fiyat sıralamasının birlikte uygulanması.
5. 320 × 800 telefon ve 800 × 1100 tablet düzenlerinde 1,5 kat yazı ölçeğiyle taşma kontrolü.
6. Aramadan ürün detayına, sepete ve boş sepetten kataloğa dönüş akışı.

`flutter analyze` kontrolünde sorun bulunmadı.

## Android cihaz testi

Android emülatöründe `flutter drive` ile katalogdan sepete uçtan uca akış çalıştırıldı. Arama sonucundan ürün açma, sepete ekleme, adedi ikiye çıkarma, 698,00 ₺ toplamını doğrulama, simülasyon açıklamasını açma ve ürünü kaldırarak boş sepete geçme kontrolleri başarılı oldu.

Ana sayfa, ürün listesi, ürün detayı, dolu ve boş sepet ekranları aynı test çalışmasından kaydedildi. Ekran görüntüleri `docs/screenshots` klasöründedir.

Ekran görüntülerini yeniden üretmek için:

```sh
flutter drive --driver=test_driver/screenshots.dart --target=integration_test/app_test.dart --dart-define=SCREENSHOTS=true -d <android-cihaz-kimliği>
```

## Yayın APK'sı

`flutter build apk --release` ile kurulabilir APK üretildi. Android emülatörüne kurulum başarılı oldu; ana ekranın açıldığı ve uygulama işleminin çalışmaya devam ettiği doğrulandı. Kontrol sırasında AndroidRuntime hata kaydı bulunmadı. Yayın sürümünün açılış görüntüsü `screenshots/06-release-acilis.png` dosyasındadır.

Android cihaz testi ile yayın derlemesi arasında geçiş yaparken normal `flutter` komutları kullanılmalıdır. `--no-pub` seçeneği, önceki derlemeden kalan test eklentisi kaydının yenilenmesini atlayabilir.

## Platform sınırı

iOS kaynakları bulunur; Windows ortamında iOS derlemesi veya cihaz testi yapılmamıştır. Sepet bellekte tutulur; kalıcı kayıt ve gerçek ödeme kapsam dışıdır.
