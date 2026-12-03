# Hafta 8 – İnternetten Veri (API) ve Kalıcı Kayıt

## Hedefler
- JSON'un ne olduğunu ve `jsonDecode` ile Dart'ta `Map`/`List`'e nasıl dönüştüğünü görmek
- API'den gelen veriyi `Kitap` nesnesine çevirmek (`fromApi`)
- `http` paketiyle internetten veri çekmek; yükleniyor ve hata durumlarını göstermek
- `shared_preferences` ile verileri uygulama kapanınca kaybetmemek (`toJson` / `fromJson`)

## Projeyi hazırlama (bir kez)
1. VS Code'da **File > Open Folder** ile `hafta08_api_depolama` klasörünü aç.
2. Terminali aç: `Control+` ` (backtick) veya Terminal > New Terminal.
3. `flutter create .` yaz ve Return'e bas.
   - Beklenen: "All done!" yazar, `android`, `ios`, `web` klasörleri oluşur.
4. `flutter pub get` yaz.
   - Beklenen: "Got dependencies!" yazar.
5. `lib/main.dart` dosyasını aç, cihazı seç ve F5'e bas (bazı Macbook'larda `Fn+F5`).
   - Beklenen: "Kitap Rafı" başlığı, sağ üstte büyüteç simgesi, "Okunacak toplam sayfa: 1672" yazısı ve 3 kitap satırı.
6. Sağ üstteki büyüteç simgesine dokun.
   - Beklenen: "Kitap Ara" sayfası açılır: bir yazı alanı, "Ara" düğmesi ve boş bir liste. "Ara"ya basınca ekranda bir şey olmaz, Debug Console'da "Aranacak: ..." yazar.

## Görevler (main.dart içindeki TODO'lar)
Her görevden sonra `Cmd+S` ile kaydet ve ekranı kontrol et. Paket ekledikten sonra uygulamayı durdurup yeniden çalıştır.

1. **Paketleri ekle.** Uygulamayı durdur. Terminalde `flutter pub add http shared_preferences` yaz. Dosyanın en üstüne şu satırları ekle:
   `import 'dart:convert';`, `import 'package:http/http.dart' as http;`, `import 'package:shared_preferences/shared_preferences.dart';`
   - Beklenen: Terminalde "Changed 2 dependencies!" benzeri bir satır görünür. `pubspec.yaml` içinde `dependencies:` altında `http:` ve `shared_preferences:` satırları belirir. Uygulama yeniden çalışınca eskisi gibi açılır. (Henüz kullanmadığın import'lar için sarı uyarı çıkabilir, normaldir.)
2. **JSON'u Kitap'a çevir (internet yok).** `Kitap` sınıfına `factory Kitap.fromApi(Map<String, dynamic> json)` ekle. `ara()` içinde `ornekCevap` metnini `jsonDecode` ile çöz, `docs` listesini `Kitap` listesine çevirip `sonuclar`'a ata (`setState` ile).
   - Beklenen: "Ara"ya basınca (yazı alanına ne yazarsan yaz) listede iki satır görünür: "Sefiller", altında "Victor Hugo • 1488 sayfa" ve "Bilinmeyen Bir Kitap", altında "Bilinmiyor • 0 sayfa" (ikinci kitapta yazar ve sayfa bilgisi olmadığı için varsayılanlar görünür). Bir satıra dokununca Kitap Rafı'na dönülür ve kitap listenin sonuna eklenir.
3. **Gerçek API'ye bağlan.** `ornekCevap` yerine `http.get(...)` ile `openlibrary.org` arama adresine istek at (adres TODO 3'te yazıyor). Türkçe karakterler için `utf8.decode(cevap.bodyBytes)` kullan.
   - Beklenen: Yazı alanına "sefiller" yazıp "Ara"ya basınca birkaç saniye sonra en çok 10 kitap listelenir. Bazı kitaplarda "Bilinmiyor" veya "0 sayfa" yazması normaldir. İnternet yoksa listede bir şey değişmez (görev 4'te bunu düzelteceksin).
4. **Yükleniyor ve hata durumu.** İstek başlarken `yukleniyor = true` yap, bitince `false`. Hata olursa `hata` değişkenine bir metin yaz. `await`'ten sonra `if (!mounted) return;` ekle. Bütün işi `try/catch` içine al.
   - Beklenen: "Ara"ya basınca küçük bir yükleniyor halkası döner, sonuç gelince kaybolur. Uçak moduna alıp ara: kırmızı bir "Arama başarısız: ..." yazısı çıkar, uygulama çökmez.
5. **Kalıcı kayıt.** `Kitap`'a `toJson()` ve `Kitap.fromJson(...)` ekle. `_BookListPageState`'e `kaydet()` ve `yukle()` yaz (`SharedPreferences`, `jsonEncode`). `initState` içinde `yukle()`'yi çağır. Anahtar çevrilince ve kitap eklenince `kaydet()` çağır.
   - Beklenen: Bir kitap ekle, bir anahtarı çevir. Uygulamayı tamamen durdur ve F5 ile yeniden çalıştır. Eklediğin kitap ve anahtarın durumu hâlâ oradadır. (İlk çalıştırmada kayıt yoksa 3 örnek kitap görünür.)

Önce kendin dene, takılınca AI aracından yardım iste.

## Prompt örnekleri
1. "Dart'ta jsonDecode ne döndürür? Map<String, dynamic> ve List<dynamic> farkını kısa örnekle anlat."
2. "Aşağıdaki JSON'dan Kitap sınıfı için factory constructor yaz. Bazı alanlar eksik olabilir, varsayılan değer kullan. Ek paket ekleme: <JSON'u yapıştır>"
3. "Flutter'da http.get ile veri çekerken yükleniyor ve hata durumunu try/catch ve setState ile nasıl gösteririm? Yalnızca http paketi kullan."
4. "shared_preferences ile bir List<Kitap>'ı JSON metni olarak nasıl kaydedip geri yüklerim? toJson/fromJson ile göster."

## Kod okuma soruları
- `json['author_name']` neden doğrudan `String` değil, bir listedir? İlk yazarı almak için ne yapılır?
- `await` olmadan `http.get(...)` yazsak ne olurdu?
- `jsonDecode(...)` ile `Kitap.fromApi(...)` arasındaki fark nedir: biri neyi, diğeri neyi çevirir?
- Uygulama kapanınca neden `kitaplar` listesi kaybolur, `shared_preferences` bunu nasıl çözer?

## Ödev
1. Bu haftaki görevleri bitir (özellikle 3, 4 ve 5).
2. Final projen için ara kontrol Hafta 9'da. Bu hafta projenin **veri** kısmını düşün: verilerin nereden gelecek (kendi listen mi, bir API mi), uygulama kapanınca bir şey saklaman gerekecek mi? Üç cümleyle not al.
3. Bugünkü agent demosunu kendi AI aracınla tekrar edip AI günlüğüne bir satır yaz.
