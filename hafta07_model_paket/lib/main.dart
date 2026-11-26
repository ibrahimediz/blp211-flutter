import 'package:flutter/material.dart';

// HAFTA 7 - BAŞLANGIÇ ŞABLONU: Kitap Rafı (Map ile)
// Bu dosya çalışır durumdadır. Veriler şimdilik Map içinde tutuluyor.
// Derste bunun neden risklı olduğunu görüp model sınıfına geçeceğiz.

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BLP211 Hafta 7',
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      home: const BookListPage(),
    );
  }
}

class BookListPage extends StatefulWidget {
  const BookListPage({super.key});

  @override
  State<BookListPage> createState() => _BookListPageState();
}

class _BookListPageState extends State<BookListPage> {
  // Her kitap bir Map: anahtarlar 'ad', 'yazar', 'sayfa', 'okundu'.
  final List<Map<String, dynamic>> kitaplar = [
    {'ad': 'Sefiller', 'yazar': 'Victor Hugo', 'sayfa': 1488, 'okundu': false},
    {
      'ad': 'Küçük Prens',
      'yazar': 'Antoine de Saint-Exupéry',
      'sayfa': 96,
      'okundu': true,
    },
    {'ad': 'Simyacı', 'yazar': 'Paulo Coelho', 'sayfa': 184, 'okundu': false},
    {
      'ad': 'Suç ve Ceza',
      'yazar': 'Fyodor Dostoyevski',
      'sayfa': 576,
      'okundu': false,
    },
    {
      'ad': 'Hayvan Çiftliği',
      'yazar': 'George Orwell',
      'sayfa': 152,
      'okundu': true,
    },
  ];

  // Okunmamış kitapların toplam sayfa sayısı.
  int okunacakSayfa() {
    int toplam = 0;
    for (final kitap in kitaplar) {
      if (kitap['okundu'] == false) {
        toplam += kitap['sayfa'] as int;
      }
    }
    return toplam;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kitap Rafı')),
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
                    kitap['okundu'] == true
                        ? Icons.check_circle
                        : Icons.menu_book,
                  ),
                  title: Text(kitap['ad']),
                  subtitle: Text('${kitap['yazar']} • ${kitap['sayfa']} sayfa'),
                  trailing: Switch(
                    value: kitap['okundu'],
                    onChanged: (yeniDeger) {
                      setState(() {
                        kitap['okundu'] = yeniDeger;
                      });
                    },
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => BookDetailPage(kitap: kitap),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class BookDetailPage extends StatelessWidget {
  const BookDetailPage({super.key, required this.kitap});

  final Map<String, dynamic> kitap;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kitap Detayı')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              kitap['ad'],
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text('Yazar: ${kitap['yazar']}'),
            Text('Sayfa: ${kitap['sayfa']}'),
            Text(kitap['okundu'] == true ? 'Okundu' : 'Henüz okunmadı'),
          ],
        ),
      ),
    );
  }
}

// TODO 1: Hatayı gör. Listedeki title satırını Text(kitap['adi']) yap (bilerek yanlış),
//         Hot Restart yap ve hata ekranını incele. Sonra düzelt.
// TODO 2: Kitap adlı bir model sınıfı yaz (ad, yazar, sayfa, okundu).
// TODO 3: Map listesini List<Kitap> yap ve her yerde kitap['ad'] yerine kitap.ad kullan.
// TODO 4: pubspec.yaml'a intl paketini ekle (flutter pub add intl). Kitap sınıfına
//         eklenmeTarihi (DateTime) alanı koy, detay sayfasında gün.ay.yıl biçiminde göster.
// TODO 5: "+" düğmesiyle yeni kitap ekleme sayfası aç (AddBookPage).
//         Kaydedilince Kitap nesnesini Navigator.pop ile geri döndür ve listeye ekle.
