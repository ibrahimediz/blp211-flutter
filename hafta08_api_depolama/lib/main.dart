import 'package:flutter/material.dart';

// HAFTA 8 - BAŞLANGIÇ ŞABLONU: Kitap Rafı + Kitap Ara (API) + Kalıcı Kayıt
// Bu dosya çalışır durumdadır. Kitap Rafı yerel listeden çalışır.
// "Ara" sayfası açılır ama henüz arama yapmaz. TODO'ları sırayla yap.

// Gerçek API cevabına benzeyen örnek veri (internet olmadan denemek için).
// İkinci kitapta yazar ve sayfa bilgisi YOK, bilerek.
const String ornekCevap = '''
{
  "numFound": 2,
  "docs": [
    {"title": "Sefiller", "author_name": ["Victor Hugo"], "number_of_pages_median": 1488},
    {"title": "Bilinmeyen Bir Kitap"}
  ]
}
''';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BLP211 Hafta 8',
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      home: const BookListPage(),
    );
  }
}

class Kitap {
  Kitap({
    required this.ad,
    required this.yazar,
    required this.sayfa,
    this.okundu = false,
    DateTime? eklenmeTarihi,
  }) : eklenmeTarihi = eklenmeTarihi ?? DateTime.now();

  final String ad;
  final String yazar;
  final int sayfa;
  bool okundu;
  final DateTime eklenmeTarihi;

  // TODO 2: factory Kitap.fromApi(Map<String, dynamic> json) yaz.
  //         API alanları: 'title' (metin), 'author_name' (metin LİSTESİ), 'number_of_pages_median' (sayı).
  //         Alan yoksa varsayılan kullan: ad 'Adsız', yazar 'Bilinmiyor', sayfa 0.

  // TODO 5: Map<String, dynamic> toJson() ve factory Kitap.fromJson(Map<String, dynamic> json) yaz.
  //         Kayıt için kullanılacak anahtarlar: 'ad', 'yazar', 'sayfa', 'okundu', 'eklenmeTarihi'.
  //         Tarih için toIso8601String() ve DateTime.parse() kullan.
}

class BookListPage extends StatefulWidget {
  const BookListPage({super.key});

  @override
  State<BookListPage> createState() => _BookListPageState();
}

class _BookListPageState extends State<BookListPage> {
  final List<Kitap> kitaplar = [
    Kitap(ad: 'Sefiller', yazar: 'Victor Hugo', sayfa: 1488),
    Kitap(
      ad: 'Küçük Prens',
      yazar: 'Antoine de Saint-Exupéry',
      sayfa: 96,
      okundu: true,
    ),
    Kitap(ad: 'Simyacı', yazar: 'Paulo Coelho', sayfa: 184),
  ];

  // TODO 5: Uygulama açılınca kayıtlı kitapları yükle (initState içinde),
  //         liste her değiştiğinde (anahtar çevrilince, kitap eklenince) kaydet.

  int okunacakSayfa() {
    int toplam = 0;
    for (final kitap in kitaplar) {
      if (!kitap.okundu) {
        toplam += kitap.sayfa;
      }
    }
    return toplam;
  }

  Future<void> kitapAra() async {
    final secilen = await Navigator.push<Kitap>(
      context,
      MaterialPageRoute(builder: (context) => const SearchPage()),
    );
    if (secilen != null) {
      setState(() {
        kitaplar.add(secilen);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kitap Rafı'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            tooltip: 'Kitap ara',
            onPressed: kitapAra,
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text('Okunacak toplam sayfa: ${okunacakSayfa()}'),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: kitaplar.length,
              itemBuilder: (context, index) {
                final kitap = kitaplar[index];
                return ListTile(
                  leading: Icon(
                    kitap.okundu ? Icons.check_circle : Icons.menu_book,
                  ),
                  title: Text(kitap.ad),
                  subtitle: Text('${kitap.yazar} • ${kitap.sayfa} sayfa'),
                  trailing: Switch(
                    value: kitap.okundu,
                    onChanged: (yeniDeger) {
                      setState(() {
                        kitap.okundu = yeniDeger;
                      });
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final aramaController = TextEditingController();
  List<Kitap> sonuclar = [];
  bool yukleniyor = false;
  String? hata;

  @override
  void dispose() {
    aramaController.dispose();
    super.dispose();
  }

  Future<void> ara() async {
    debugPrint('Aranacak: ${aramaController.text}');
    // TODO 1: Önce paketleri ekle (flutter pub add http shared_preferences) ve import'ları yaz.
    // TODO 2: ornekCevap metnini jsonDecode ile Map'e çevir, 'docs' listesini
    //         Kitap.fromApi ile Kitap listesine dönüştür ve sonuclar'a ata (setState).
    // TODO 3: ornekCevap yerine gerçek isteği at: http.get(Uri.https('openlibrary.org',
    //         '/search.json', {'q': arama, 'limit': '10'})). Türkçe karakter için
    //         utf8.decode(cevap.bodyBytes) kullan.
    // TODO 4: İstek sürerken yukleniyor = true yap (halka göster), hata olursa
    //         hata metnini ekranda göster. await'ten sonra mounted kontrolü unutma.
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kitap Ara')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: aramaController,
              decoration: const InputDecoration(labelText: 'Kitap veya yazar'),
              onSubmitted: (_) => ara(),
            ),
            const SizedBox(height: 12),
            ElevatedButton(onPressed: ara, child: const Text('Ara')),
            if (yukleniyor)
              const Padding(
                padding: EdgeInsets.all(16),
                child: CircularProgressIndicator(),
              ),
            if (hata != null)
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(hata!, style: const TextStyle(color: Colors.red)),
              ),
            Expanded(
              child: ListView.builder(
                itemCount: sonuclar.length,
                itemBuilder: (context, index) {
                  final kitap = sonuclar[index];
                  return ListTile(
                    title: Text(kitap.ad),
                    subtitle: Text('${kitap.yazar} • ${kitap.sayfa} sayfa'),
                    trailing: const Icon(Icons.add),
                    onTap: () => Navigator.pop(context, kitap),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
