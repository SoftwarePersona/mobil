# Doku — Mini Katalog

Gündelik yaşama eşlik eden nesneler için Flutter ile geliştirilmiş bir mobil katalog. Ürünleri keşfetme, arama, kategoriye göre filtreleme, ayrıntıları inceleme ve sepet oluşturma akışlarını içerir.

**Geliştirici:** Hasan Emre Bircan  
**Eğitim:** Software Persona · Mobil Uygulama Geliştirme  
**Flutter:** 3.35.7 stable · **Dart:** 3.9.2

## Ekran görüntüleri

![Doku ekranları](docs/ekran-onizleme.png)

[Ana sayfa](docs/screenshots/01-ana-sayfa.png) · [Ürün listesi](docs/screenshots/02-urun-listesi.png) · [Ürün detayı](docs/screenshots/03-urun-detayi.png) · [Sepet](docs/screenshots/04-sepet.png) · [Boş sepet](docs/screenshots/05-bos-sepet.png)

Görüntüler Android emülatöründe çalışan uygulamadan alınmıştır. Proje kapsamı ve eğitim kazanımları [proje açıklamasında](docs/proje-notlari.md), doğrulama bilgileri [test sonuçlarında](docs/test-sonuclari.md) yer alır.

## Özellikler

- Sekiz ürün, dört kategori ve özgün yerel illüstrasyonlar.
- Türkçe karakterleri destekleyen arama, kategori filtresi ve fiyat sıralaması.
- Ürün detayı, açıklama, malzeme, ölçü ve renk bilgileri.
- Sepete ekleme, adet değiştirme, kaldırma ve toplam hesaplama.
- Boş sepet, sonuç bulunamadı, yükleniyor ve yükleme hatası durumları.
- Telefon ve geniş ekranlara uyarlanan ürün ızgarası.
- İnternet gerektirmeyen yerel JSON ve görsel asset yönetimi.

Bu proje bir katalog ve sepet simülasyonudur. Gerçek ödeme, üyelik veya sipariş oluşturma işlemi içermez. Sepet yalnızca uygulama oturumu boyunca bellekte tutulur; uygulama tamamen kapatıldığında sıfırlanır. Ürün ve fiyatlar örnektir.

## Çalıştırma

Flutter 3.35.7, Android Studio, Android SDK ve bir Android emülatörü veya USB hata ayıklaması açık bir Android cihaz gerekir. VS Code üzerinde Flutter ve Dart uzantıları kullanılabilir.

Windows üzerinde projeyi `C:\dev\mobil` gibi Türkçe karakter içermeyen kısa bir klasöre klonlayın. Flutter'ın shader derleyicisi Türkçe karakter içeren yollarda dosya yazma hatası verebilir. Android derleme yapılandırması Gradle 8.14 ve NDK 27.0.12077973 kullanır; eksik bileşenler ilk derlemede indirilir.

```sh
git clone https://github.com/SoftwarePersona/mobil.git
cd mobil
flutter pub get
flutter doctor
flutter devices
flutter run
```

Birden fazla cihaz varsa `flutter run -d <cihaz-kimliği>` kullanılır. Android Studio → Device Manager üzerinden bir Android sanal cihazı başlatılabilir.

```sh
flutter analyze
flutter test
flutter test integration_test/app_test.dart -d <android-cihaz-kimliği>
flutter build apk --release
```

APK çıktısı: `build/app/outputs/flutter-apk/app-release.apk`. Eğitim için üretilen APK geliştirme anahtarıyla imzalanır; mağaza dağıtımı için ayrı yayın anahtarı gerekir.

Android ve iOS proje dosyaları bulunur. iOS derlemesi için macOS ve Xcode gerekir; Windows üzerinde iOS derlemesi yapılmamıştır. Web hedefi ek geliştirme önizlemesi amacıyla tutulmuştur.

## Proje yapısı

```text
lib/
  main.dart                       Giriş noktası
  app.dart                        Uygulama ve named route tanımları
  theme.dart                      Renkler ve ortak görünüm
  models/product.dart             Ürün modeli ve JSON dönüşümleri
  services/catalog_repository.dart  Yerel JSON okuma
  state/cart.dart                 Sepet ve toplam hesapları
  screens/                        Katalog, detay ve sepet
  widgets/shared.dart             Ortak bileşenler
assets/data/products.json         Ürün verileri
assets/images/                    Yerel illüstrasyonlar
test/                             Birim ve widget testleri
integration_test/                 Android kullanıcı akışı testi
docs/                             Ekran görüntüleri ve açıklamalar
tools/generate_art.py             İllüstrasyon üretim aracı
```

## Teknik yaklaşım

Katalog `rootBundle.loadString` ile okunur ve `Product.fromJson` ile Dart nesnelerine dönüştürülür. `toJson` ters dönüşümü sağlar. Ürünler `GridView.builder`, sepet `ListView.separated` ile listelenir. Izgara, başlık ve filtrelerle tek kaydırma alanını paylaşır.

`Navigator.pushNamed` ile açılan `/product` rotasına ürün nesnesi `arguments` üzerinden aktarılır. `MaterialPageRoute` ekranı oluşturur. Arama ve filtreler `StatefulWidget` ve `setState`, sepet SDK içindeki `ChangeNotifier` ve `ListenableBuilder` ile güncellenir. Fiyatlar kuruş olarak tamsayı tutulur.

Çalışma zamanı için Flutter SDK dışında paket eklenmemiştir. Testler yalnızca SDK içindeki `flutter_test` ve `integration_test` araçlarını kullanır. Yönergedeki yerel JSON simülasyonu tercih edilmiştir; harici API veya görsel servisine bağımlılık yoktur.

İllüstrasyonlar proje için kodla oluşturulmuştur; üçüncü taraf ürün fotoğrafı kullanılmaz. Yeniden üretmek için Python ve Pillow gerekir. Bu araç mobil uygulamanın çalışması için gerekli değildir.

```sh
python -m pip install Pillow
python tools/generate_art.py
```
