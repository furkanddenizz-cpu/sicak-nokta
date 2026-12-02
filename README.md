# Sıcak Nokta – Konum Tabanlı Sosyal Yardım Uygulaması

> Location-based mobile app that helps people in need find nearby free meal / aid points in İzmir (Flutter + Firebase + Google Maps)

İzmir'de belediyeler, dernekler ve gönüllüler tarafından sağlanan sıcak yemek, çorba, kahvaltı ve kumanya gibi yardımların **nerede ve ne zaman** verildiğini ihtiyaç sahiplerinin kolayca bulabilmesi için geliştirilmiş bir mobil uygulama.

Dokuz Eylül Üniversitesi Yönetim Bilişim Sistemleri bölümü *Mobil Uygulama Geliştirme* dersi kapsamında 3 kişilik bir ekiple geliştirilmiştir (2025). Uygulama 20'den fazla yardım noktasını içeren örnek veriyle test edilmiştir.

## Özellikler

- Google Maps üzerinde tüm yardım noktalarını işaretli olarak gösterme
- Kullanıcının konumunu alıp çevresindeki noktaları görme (geolocator)
- Nokta detayları: ad, hizmet türü, açıklama
- Tek dokunuşla Google Maps üzerinden **yol tarifi** (url_launcher)
- Yardım noktası verilerinin **Firebase Realtime Database**'den okunması
- "Nasıl kullanılır" ve "Hakkında" ekranları

## Kullanılan Teknolojiler

- Flutter / Dart
- Firebase Core, Firebase Realtime Database
- google_maps_flutter, geolocator, url_launcher

## Proje Yapısı

```
lib/
  main.dart
  models/support_point.dart       Yardım noktası veri modeli
  services/firebase_service.dart  Firebase'den veri okuma
  services/location_service.dart  Konum servisi
  screens/                        Splash, menü, harita, detay, nasıl kullanılır, hakkında
```

## Kurulum

1. Flutter SDK'yı kurun.
2. Kendi Firebase projenizi oluşturup Android uygulaması ekleyin; indirdiğiniz `google-services.json` dosyasını `android/app/` klasörüne koyun.
   Realtime Database'de `support_points` altında şu alanlara sahip kayıtlar oluşturun: `id, name, latitude, longitude, description, type`.
3. Google Cloud'dan bir **Maps SDK for Android** API anahtarı alın ve `android/app/src/main/AndroidManifest.xml` içindeki `YOUR_GOOGLE_MAPS_API_KEY` yerine yazın.
4. Çalıştırın:
   ```bash
   flutter pub get
   flutter run
   ```

> Güvenlik notu: API anahtarları ve `google-services.json` bu depoda bilinçli olarak yer almaz.

## Geliştirici

**Furkan Deniz** – Yönetim Bilişim Sistemleri, Dokuz Eylül Üniversitesi
[LinkedIn](https://www.linkedin.com/in/furkan-deniz-57713322b)
