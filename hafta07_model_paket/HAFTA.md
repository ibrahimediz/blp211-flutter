# Hafta 7 – Model Sınıfı, List<Model> ve Paket Kullanımı

## Hedefler
- Verileri `Map` yerine kendi model sınıfında (`Kitap`) tutmanın neden daha güvenli olduğunu görmek
- Kendi sınıfını yazmak: alanlar, constructor, varsayılan değer
- `List<Kitap>` ile çalışmak
- `pubspec.yaml`'a paket eklemek (`intl`) ve kullanmak
- Final proje önerini hazırlamaya başlamak

## Projeyi hazırlama (bir kez)
1. VS Code'da **File > Open Folder** ile `hafta07_model_paket` klasörünü aç.
2. Terminali aç: `Control+` ` (backtick) veya Terminal > New Terminal.
3. `flutter create .` yaz ve Return'e bas.
   - Beklenen: "All done!" yazar, `android`, `ios`, `web` klasörleri oluşur.
4. `flutter pub get` yaz.
   - Beklenen: "Got dependencies!" yazar.
5. `lib/main.dart` dosyasını aç, cihazı seç ve F5'e bas (bazı Macbook'larda `Fn+F5`).
   - Beklenen: "Kitap Rafı" başlıklı bir çubuk, altında "Okunacak toplam sayfa: 2248" yazısı ve 5 kitap satırı görünür. İki kitabın (Küçük Prens, Hayvan Çiftliği) anahtarı açıktır. Bir satıra dokununca kitap detay sayfası açılır. Anahtarı çevirince üstteki toplam sayfa değişir.

## Görevler (main.dart içindeki TODO'lar)
Her görevden sonra `Cmd+S` ile kaydet ve ekranı kontrol et. Sınıf veya paket değiştirdikten sonra Hot Restart gerekebilir.

1. **Hatayı gör.** Listedeki `title: Text(kitap['ad'])` satırını bilerek yanlış yaz: `Text(kitap['adi'])`. Kaydet ve Hot Restart yap.
   - Beklenen: Kırmızı bir hata ekranı çıkar. Terminalde "type 'Null' is not a subtype of type 'String'" benzeri bir mesaj görünür. Yani yazım hatası **çalışırken** ortaya çıkıyor, yazarken kimse uyarmıyor. Sonra satırı eski haline getir.
2. **Kitap sınıfını yaz.** Dosyanın en altına `Kitap` adlı bir sınıf ekle: `ad`, `yazar`, `sayfa` (zorunlu) ve `okundu` (varsayılan `false`, sonradan değişebilir) alanları olsun.
   - Beklenen: Kod hata vermez. Ekranda henüz bir değişiklik olmaz.
3. **Map listesini `List<Kitap>` yap.** `kitaplar` listesindeki her `Map`'i `Kitap(...)` ile değiştir. `kitap['ad']` yazılan her yeri `kitap.ad` yap. `BookDetailPage`'in `kitap` parametresinin türünü `Kitap` yap.
   - Beklenen: Uygulama eskisi gibi görünür ve çalışır. Şimdi `kitap.adi` yazarsan VS Code bunu **çalıştırmadan** kırmızı çizgiyle gösterir ("The getter 'adi' isn't defined").
4. **Paket ekle.** Terminalde (uygulamayı durdurup) `flutter pub add intl` yaz. `Kitap` sınıfına `eklenmeTarihi` (`DateTime`) alanı ekle (verilmezse `DateTime.now()` olsun). Detay sayfasında `DateFormat('dd.MM.yyyy').format(...)` ile göster. Dosyanın başına `import 'package:intl/intl.dart';` yaz.
   - Beklenen: `pubspec.yaml` içinde `dependencies:` altında bir `intl:` satırı görünür. Uygulamayı tekrar çalıştırınca detay sayfasında "Eklenme tarihi: 26.11.2026" gibi gün.ay.yıl biçiminde bir tarih yazar.
5. **Yeni kitap ekle.** Liste sayfasına bir `FloatingActionButton` ekle. Basınca `AddBookPage` adlı yeni bir sayfa açılsın: kitap adı, yazar ve sayfa sayısı için üç `TextField` ve bir "Kaydet" düğmesi. Kaydet'e basınca `Navigator.pop(context, Kitap(...))` ile yeni kitabı geri döndür; liste sayfasında `await` ile al ve `setState` içinde listeye ekle.
   - Beklenen: Sağ altta "+" düğmesi görünür. Üç alanı doldurup kaydedince yeni kitap listenin sonuna eklenir ve üstteki "Okunacak toplam sayfa" güncellenir.

Önce kendin dene, takılınca AI aracından yardım iste.

## Prompt örnekleri
1. "Flutter'da Map yerine model sınıfı kullanmanın avantajı nedir? Bir Kitap sınıfı örneğiyle kısaca anlat."
2. "Aşağıdaki Map listesini Kitap model sınıfına çevirmek istiyorum. Alanlar: ad, yazar, sayfa, okundu (varsayılan false). Yalnızca Kitap sınıfını ve listenin yeni halini göster, ek paket ekleme: <kodu yapıştır>"
3. "flutter pub add intl ne yapar? pubspec.yaml'da neyi değiştirir? DateFormat ile tarihi gün.ay.yıl yazmayı kısa bir örnekle göster."

## Kod okuma soruları
- `Kitap(ad: 'Simyacı', yazar: 'Paulo Coelho', sayfa: 184)` çağrısında `okundu` verilmediği halde kod neden çalışır?
- `kitap['adi']` ile `kitap.adi` yazım hatalarının farkı nedir: hangisi çalıştırmadan, hangisi çalışırken ortaya çıkar?
- `pubspec.yaml`'a bir paket eklemek ile `import 'package:intl/intl.dart';` yazmak aynı şey midir?

## Ödev: Final proje önerisi
Final projen bireysel veya 2-3 kişilik grupla yapılacak. Bu hafta projenin **önerisini** hazırla. Bir sayfayı geçmesin ve şunları içersin:

1. **Proje adı** ve tek cümlelik açıklaması
2. **Kimin için, hangi sorunu çözüyor?** (2-3 cümle)
3. **En az 3 ekran:** her ekranın adı ve ne işe yaradığı
4. **Hangi veriyi tutacak?** Model sınıfını düşün: sınıfın adı ve alanları (ör. `Kitap`: ad, yazar, sayfa, okundu)
5. **Düşündüğün paketler** (varsa) ve neden
6. **Ekip:** bireysel mi, 2-3 kişi mi (adlar)
7. **Hangi AI aracını kullanacaksın?**

Önerinin nasıl ve ne zaman teslim edileceğini derste duyuracağım.

Ayrıca bugünkü agent demosunu kendi AI aracınla tekrar edip AI günlüğüne bir satır yaz.
