# Hafıza Oyunu (Memory Matching Game)

Bu proje, Flutter ile geliştirilmiş bir eşleştirme oyunudur. MVVM mimarisi ve Riverpod state management kullanır.

## 🎮 Oyun Özellikleri

### Temel Mekanik
- 4x4 (genişletilebilir) grid yapısında kart eşleştirme oyunu
- Aynı türden iki kartı eşleştirerek puan kazanma
- Tüm kartlar eşleştirildiğinde oyun tamamlama

### Eşleştirme ve Bilgi Sistemi
- Başarılı eşleşmelerde animasyonlu kart çevirme
- Eşleşen kartlar için bilgi penceresi görüntüleme
- Her kart hakkında detaylı bilgiler (yaşadığı yer, özellikler, hikaye vs.)

### Koleksiyon Sistemi
- Ana ekranın alt kısmında koleksiyon sekmesi
- Eşleştirilen tüm öğelerin listelenmesi
- Alfabetik sıralama ve görsel destekli sunum
- Koleksiyondan kartlara tıklayarak tekrar bilgi görüntüleme

## 🎨 Temalar

### 1. Hayvanlar 🐾
- Aslan, Fil, Kaplan, Panda, Zürafa, Köpek, Kedi, Balık
- Her hayvan için: yaşadığı yer, kilosu, hikayesi, özellikleri

### 2. Meyveler 🍎
- Elma, Muz, Portakal, Üzüm, Çilek, Şeftali, Ananas, Kiraz
- Her meyve için: yetiştiği bölge, faydaları, özellikleri

### 3. Ülkeler 🌍
- Türkiye, Almanya, Japonya, Brezilya, Fransa, İngiltere, Kanada, Avustralya
- Her ülke için: başkent, nüfus, kıta, özellikler

### 4. Renkler 🎨
- Kırmızı, Mavi, Yeşil, Sarı, Mor, Turuncu, Pembe, Siyah
- Sade öğrenme amaçlı tema (bilgi penceresi yok)

## 🏗️ Teknik Detaylar

### Mimari
- **MVVM Pattern**: Model-View-ViewModel mimarisi
- **State Management**: Riverpod kullanımı
- **Code Generation**: Riverpod Generator ve JSON Serializable

### Kullanılan Paketler
- `flutter_riverpod`: State management
- `riverpod_annotation` & `riverpod_generator`: Code generation
- `flutter_animate`: Animasyonlar
- `flutter_staggered_animations`: Staggered animasyonlar
- `uuid`: Unique ID üretimi
- `shared_preferences`: Local storage
- `json_annotation` & `json_serializable`: JSON serialization

### Klasör Yapısı
```
lib/
├── models/          # Data models
├── views/           # UI screens
├── viewmodels/      # Business logic & providers
├── services/        # Business services
├── widgets/         # Reusable UI components
├── data/           # Static data & theme content
└── utils/          # Helper functions
```

## 🚀 Kurulum ve Çalıştırma

### Gereksinimler
- Flutter SDK (3.8.1+)
- Dart (3.8.1+)

### Kurulum Adımları

1. **Projeyi klonlayın:**
```bash
git clone [repo-url]
cd hafiza_oyunu
```

2. **Bağımlılıkları yükleyin:**
```bash
flutter pub get
```

3. **Code generation çalıştırın:**
```bash
flutter pub run build_runner build
```

4. **Uygulamayı çalıştırın:**
```bash
flutter run
```

### Desteklenen Platformlar
- ✅ Android
- ✅ iOS
- ✅ Windows
- ✅ macOS
- ✅ Web
- ✅ Linux

## 🎯 Oyun Kuralları

1. **Oyun Başlangıcı**: Bir tema seçin ve oyuna başlayın
2. **Kart Çevirme**: Aynı anda maksimum 2 kart çevrilebilir
3. **Eşleştirme**: Aynı kartları eşleştirmeye çalışın
4. **Puan Kazanma**: Daha az hamlede eşleştirme = daha yüksek puan
5. **Oyun Bitişi**: Tüm kartlar eşleştirildiğinde tebrik ekranı
6. **Koleksiyon**: Eşleştirilen kartlar koleksiyona eklenir

## 🏆 Puan Sistemi

- **Temel Puan**: Her eşleşme için 100 puan
- **Hamle Bonusu**: Daha az hamle = daha yüksek puan
- **Minimum Puan**: Her eşleşme için en az 10 puan garantisi

## 🎨 UI/UX Özellikleri

- **Temaya Özel Renkler**: Her tema için özel renk paleti
- **Animasyonlar**: Smooth kart çevirme ve eşleşme animasyonları
- **Responsive Design**: Farklı ekran boyutlarına uyum
- **Accessibility**: Kolay kullanım ve erişilebilirlik

## 📱 Ekran Görüntüleri

### Ana Menü
- Tema seçim ekranı
- Modern ve renkli tasarım
- Alt navigasyon ile koleksiyon erişimi

### Oyun Ekranı
- 4x4 kart grid düzeni
- Üst kısımda oyun istatistikleri
- Real-time skor takibi

### Bilgi Penceresi
- Eşleşen kartlar hakkında detaylı bilgi
- Tema rengine uygun tasarım
- Kolay okunabilir format

### Koleksiyon Ekranı
- Temaya göre gruplandırılmış kartlar
- İstatistik gösterimi
- Toplanan kartları tekrar görüntüleme

## 🔧 Geliştirme

### Code Generation
Model değişikliklerinden sonra:
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### Debug
```bash
flutter run --debug
```

### Release Build
```bash
flutter build apk --release  # Android
flutter build ios --release  # iOS
flutter build windows --release  # Windows
```

## 📄 Lisans

Bu proje eğitim amaçlı geliştirilmiştir.

---

**Not**: Bu oyun, çocukların ve yetişkinlerin eğlenerek öğrenmesi için tasarlanmıştır. Her tema farklı bilgi türleri sunarak hem eğlenceli hem de öğretici bir deneyim sağlar.
