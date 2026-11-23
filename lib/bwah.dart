import 'package:flutter/material.dart';
//void main() {
  //runApp(const PinterestGalleryApp());
//}

class PinterestGalleryApp extends StatelessWidget {
  const PinterestGalleryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sticker Gallery',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFF121212), // Dark mode ala Pinterest
        brightness: Brightness.dark,
      ),
      home: const GalleryScreen(),
    );
  }
}

// Model Data sederhana: Nama Gambar & URL/Path Gambar
class ImageItem {
  final String title;
  final String imageUrl;
  final double height; // Variasi tinggi untuk efek Pinterest Grid
  final String desc;

  ImageItem({
    required this.title,
    required this.imageUrl,
    required this.height,
    required this.desc,
  });
}

class GalleryScreen extends StatelessWidget {
  const GalleryScreen({super.key});

  // --- DATA GAMBAR (GANTI GAMBAR DAN NAMA DI SINI) ---
  List<ImageItem> get imagesList => [
        ImageItem(
          title: 'Radit Investasi',
          imageUrl: 'gambar/raditinvestasi.jpg', // Ganti gambar Anda
          height: 150,
          desc: 'Mas Radit telah Berinvestasi'
        ),
        ImageItem(
          title: 'Mixowi',
          imageUrl: 'gambar/jokowi.jpg', // Ganti gambar Anda
          height: 150,
          desc: 'We wok de tok versi Mixue'
        ),
        ImageItem(
          title: 'Pragowo',
          imageUrl: 'gambar/prabowo.jpg', // Ganti gambar Anda
          height: 150,
          desc: 'Hey!!! Antek-Antek Ashing! Saya Pragowo, dan Orang desa aja Gak pake Dolar'
        ),
        ImageItem(
          title: 'Team Ghufron',
          imageUrl: 'gambar/teamghufron.jpg', // Ganti gambar Anda
          height: 150,
          desc: 'Pemanah Handal dari Furious, dan dia Dingin tetapi tidak Kejam!'
        ),
        ImageItem(
          title: 'Sonic Sabar',
          imageUrl: 'gambar/sabar.jpg', // Ganti gambar Anda
          height: 150,
          desc: 'Kesabaran(K#,Sabar)'
        ),
        ImageItem(
          title: 'Ryb4u',
          imageUrl: 'gambar/bwabwah.jpg', // Ganti gambar Anda
          height: 150,
          desc: 'Sybau Versi Kelinci, Plot Twist orangnya ada di suatu tempat'
        ),
      ];

  @override
  Widget build(BuildContext context) {
    // Membagi item gambar menjadi 2 kolom (Kiri & Kanan)
    final List<ImageItem> leftColumn = [];
    final List<ImageItem> rightColumn = [];

    for (int i = 0; i < imagesList.length; i++) {
      if (i % 2 == 0) {
        leftColumn.add(imagesList[i]);
      } else {
        rightColumn.add(imagesList[i]);
      }
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF121212),
        elevation: 0,
        title: const Text(
          'Gallery',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              showSearch(
                context: context,
                delegate: ImageSearchDelegate(imagesList: imagesList),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.more_horiz),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Kolom Kiri
            Expanded(
              child: Column(
                children: leftColumn
                    .map((item) => ImageCard(item: item))
                    .toList(),
              ),
            ),
            const SizedBox(width: 10),
            // Kolom Kanan
            Expanded(
              child: Column(
                children: rightColumn
                    .map((item) => ImageCard(item: item))
                    .toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Widget Kartu yang Menampilkan Gambar dan Nama
class ImageCard extends StatelessWidget {
  final ImageItem item;

  const ImageCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF1E1E1E),
          borderRadius: BorderRadius.circular(16),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. GAMBAR PERSEGI (1:1)
            AspectRatio(
              aspectRatio: 1,
              child: Image.asset(
                item.imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey[800],
                    child: const Center(
                      child: Icon(Icons.broken_image, color: Colors.white54),
                    ),
                  );
                },
              ),
            ),

            // 2. NAMA GAMBAR & ELEVATED BUTTON
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Nama Gambar
                  Text(
                    item.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),

                  // Elevated Button Memenuhi Lebar Kartu
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context, MaterialPageRoute(
                          builder: (context) => DetailScreen(item: item)
                        )
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.redAccent,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text('Lihat'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DetailScreen extends StatelessWidget {
  final ImageItem item;

  const DetailScreen({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: Text(item.title),
        backgroundColor: const Color(0xFF121212),
        elevation: 0,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // 1. Gambar mengisi sisa ruang layar tanpa scroll
              Expanded(
                child: Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.asset(
                      item.imageUrl,
                      fit: BoxFit.contain, // Gambar otomatis menyesuaikan layar
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(
                          Icons.broken_image,
                          size: 100,
                          color: Colors.white54,
                        );
                      },
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // 2. Judul Gambar di bagian bawah
              Text(
                item.title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 10),

              // 3. Menambahkan keterangan gambar
              Text(
                item.desc,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 14,
                  color: Color.fromARGB(195, 255, 255, 255)
                ),
              ),
              
              const SizedBox(height: 8)

            ],
          ),
        ),
      ),
    );
  }
}

class ImageSearchDelegate extends SearchDelegate {
  final List<ImageItem> imagesList;

  ImageSearchDelegate({required this.imagesList});

  // 1. Tombol bersihkan teks di kanan atas
  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () => query = '',
      ),
    ];
  }

  // 2. Tombol kembali di kiri atas
  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () => close(context, null),
    );
  }

  // 3. Tampilan hasil saat tekan enter/search
  @override
  Widget buildResults(BuildContext context) {
    return buildFilteredList(context);
  }

  // 4. Tampilan rekomendasi saat mengetik
  @override
  Widget buildSuggestions(BuildContext context) {
    return buildFilteredList(context);
  }

  // 5. Fungsi utama ListView.builder untuk memfilter data list
  Widget buildFilteredList(BuildContext context) {
    // Filter list berdasarkan teks yang diketik di kolom pencarian
    final filteredList = imagesList.where((item) {
      return item.title.toLowerCase().contains(query.toLowerCase());
    }).toList();

    return ListView.builder(
      itemCount: filteredList.length,
      itemBuilder: (context, index) {
        final item = filteredList[index];

        return ListTile(
          leading: Image.asset(
            item.imageUrl,
            width: 50,
            height: 50,
            fit: BoxFit.cover,
          ),
          title: Text(item.title),
          onTap: () {
            // Pindah ke Halaman Detail saat item diklik
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailScreen(item: item),
              ),
            );
          },
        );
      },
    );
  }
}