# Mini Katalog

Flutter ile geliştirilmiş basit bir ürün katalog uygulaması. Ürünleri ızgara
(grid) düzeninde listeler, arama ile filtreler, ürün detayını gösterir ve
basit bir sepet yönetimi sunar. Veriler lokal bir JSON dosyasından okunur.

## Özellikler

- Ürünlerin GridView ile kart düzeninde listelenmesi
- İsme göre anlık arama / filtreleme
- Ürün detay ekranı (açıklama + özellikler)
- Sepete ekleme / çıkarma ve adet yönetimi
- Sepet ikonunda canlı ürün sayısı rozeti
- Boş sepet durumu ve toplam tutar hesabı
- Named Routes ve Route Arguments ile ekranlar arası geçiş
- Ekstra paket kullanılmadan (ChangeNotifier) durum yönetimi

## Kullanılan Teknolojiler

- Flutter 3.29.3
- Dart (Flutter SDK ile birlikte gelen sürüm)
- Yalnızca `material.dart` (harici paket yok)


## Çalıştırma Adımları

1. Depoyu klonlayın:
   \`\`\`
   git clone https://github.com/Berkinkemer/mini-katalog.git
   cd mini-katalog
   \`\`\`
2. Bağımlılıkları yükleyin:
   \`\`\`
   flutter pub get
   \`\`\`
3. Bir emulator veya bağlı cihazla çalıştırın:
   \`\`\`
   flutter run
   \`\`\`

## Ekran Görüntüleri

| Katalog | Detay | Sepet |
|---------|-------|-------|
| ![Katalog](screenshots/catalog.png) | ![Detay](screenshots/detail.png) | ![Sepet](screenshots/cart.png) |