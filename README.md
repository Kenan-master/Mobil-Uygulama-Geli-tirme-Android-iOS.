# Mini Katalog

Flutter ile geliştirilmiş basit bir ürün katalog uygulaması. Ürünler `assets/data/products.json` dosyasından okunur, ana sayfada GridView ile listelenir, detay sayfasında incelenir ve sepete eklenebilir.

## Özellikler

- Ürün arama ve filtreleme
- GridView ile kart tabanlı ürün listesi
- Navigator ve Route Arguments ile ürün detay sayfası
- Sepete ekleme, sepetten çıkarma ve toplam tutar hesabı
- Ekstra paket kullanılmadan yalnızca `material.dart` ile geliştirildi

## Kullanılan Flutter Sürümü

Flutter 3.x (Dart 3.x)

## Proje Yapısı

```
lib/
  main.dart
  models/
    product.dart
    cart_service.dart
  screens/
    home_page.dart
    product_detail_page.dart
    cart_page.dart
  widgets/
    product_card.dart
    product_image.dart
assets/
  data/products.json
```

## Çalıştırma Adımları

1. Repoyu klonlayın:
   ```
   git clone <repo-url>
   cd mini_katalog
   ```
2. Platform klasörleri yoksa oluşturun:
   ```
   flutter create .
   ```
3. Paketleri yükleyin:
   ```
   flutter pub get
   ```
4. Emulator veya fiziksel cihaz bağlıyken uygulamayı başlatın:
   ```
   flutter run
   ```

## Ekran Görüntüleri

Ekran görüntüleri `screenshots/` klasöründe yer almaktadır.
