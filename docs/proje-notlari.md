# Doku · Proje açıklaması

Hasan Emre Bircan · Software Persona · Aralık 2026

## Amaç

Flutter temel eğitimindeki widget, navigasyon, veri modelleme ve state güncelleme konularını çalışan bir mini katalogda bir araya getirmek. Doku, ev ve masaüstü nesnelerini sıcak ve sade bir görsel dille sunar.

## Kullanım akışı

Ana ekranda sekiz ürün ve öne çıkan bir seçki bulunur. Arama alanına ürün adı, kategori veya malzeme yazılabilir. Türkçe karakterler sadeleştirilerek arama yapılır; örneğin “kiyi” ifadesi “Kıyı Seramik Fincan” ürününü bulur. Kategori seçimi aramayla birlikte uygulanır. Fiyat sıralaması filtrelenmiş sonuçlar üzerinde çalışır.

Bir ürün kartına dokunulduğunda ürünün ayrıntıları açılır. Sepete eklenen ürünün sayısı üst çubuktaki rozetle gösterilir. Sepette aynı ürün tek satırda birleştirilir; adet ve satır toplamı güncellenir. Adedi bir olan ürün azaltıldığında sepetten çıkarılır. Son ürün kaldırıldığında boş sepet ekranı açılır.

“Seçkimi tamamla” düğmesi eğitim simülasyonu açıklamasını gösterir. Herhangi bir ödeme veya gerçek sipariş oluşturmaz.

## Eğitim kazanımlarının karşılıkları

| Konu | Projedeki kullanım |
| --- | --- |
| StatelessWidget / StatefulWidget | Detay ekranı ve katalog ekranı |
| Temel widget ve yerleşim | Text, Row, Column, Expanded, Padding, Container |
| Navigator ve Route Arguments | app.dart ve ürün kartından detay rotasına ürün aktarımı |
| JSON ve model | products.json, Product.fromJson / toJson |
| Dinamik ızgara | GridView.builder ile ürün kartları |
| Dinamik liste | ListView.separated ile sepet satırları |
| Image.asset | Ürün ve seçki illüstrasyonları |
| Arama / filtre | Ürün adı, malzeme ve kategori üzerinde arama |
| State güncelleme | setState ve ChangeNotifier |
| Klasörleme | models, services, state, screens, widgets |

## Kapsam ve sınırlar

Veriler yerel JSON dosyasından okunur. Bu tercih, yönergedeki JSON simülasyonu ve ekstra paket kullanılmaması koşullarıyla uyumludur. Uygulama çevrimdışı çalışır. Sepet kalıcı depolamaya yazılmaz. iOS kaynak dosyaları hazırlanmıştır; iOS çalıştırma ve imzalama doğrulaması Windows ortamında yapılmamıştır.
