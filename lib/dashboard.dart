import 'package:flutter/material.dart';
import 'package:flutter_application_1/presentation/screen/doa_screen.dart';
import 'package:flutter_application_1/presentation/screen/kajian_screen.dart';
import 'zakat.dart';
import 'jadwalsholat.dart';


void main() {
  runApp(const BitaqwaApp());
}

class BitaqwaApp extends StatelessWidget {
  const BitaqwaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bitaqwa App',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Sans-Serif',
      ),
      home: const DashboardScreen(),
    );
  }
}

// Model Data Gambar/Inspirasi
class ImageItem {
  final String title;
  final String imageUrl;

  ImageItem({
    required this.title,
    required this.imageUrl,
  });
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  // --- DATA INSPIRASI (GANTI DENGAN ASSET LOKAL ANDA) ---
  List<ImageItem> get inspirationList => [
        ImageItem(
          title: 'Ramadhan',
          imageUrl: 'gambar/ramadhan.jpg',
        ),
        ImageItem(
          title: 'Al-Fatihah',
          imageUrl: 'gambar/alfatihah.jpg',
        ),
        ImageItem(
          title: 'Kamar-Kamar Kemuliaan',
          imageUrl: 'gambar/kemuliaan.jpg',
        ),
        ImageItem(
          title: 'Isra Miraj',
          imageUrl: 'gambar/isra.jpg',
        ),
      ];

  @override
  Widget build(BuildContext context) {
    // Membagi item gambar menjadi 2 kolom (Kiri & Kanan)
    final List<ImageItem> leftColumn = [];
    final List<ImageItem> rightColumn = [];

    for (int i = 0; i < inspirationList.length; i++) {
      if (i % 2 == 0) {
        leftColumn.add(inspirationList[i]);
      } else {
        rightColumn.add(inspirationList[i]);
      }
    }

    String getHeaderImageByTime() {
      final hour = DateTime.now().hour; // Mengambil jam saat ini (0 - 23)

      if (hour >= 4 && hour < 11) {
        return 'gambar/pagi.jpg';   // Jam 04.00 - 10.59 (Pagi)
      } else if (hour >= 11 && hour < 15) {
        return 'gambar/siang.jpg';  // Jam 11.00 - 14.59 (Siang)
      } else if (hour >= 15 && hour < 18) {
        return 'gambar/sore.jpg';   // Jam 15.00 - 17.59 (Sore)
      } else {
        return 'gambar/malam.jpg';  // Jam 18.00 - 03.59 (Malam)
      }
    }

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. HEADER DENGAN BACKGROUND OTOMATIS BERDASARKAN WAKTU
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  height: 220,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(getHeaderImageByTime()), // <-- Gambar dinamis berdasarkan jam
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                 // Badge Ucapan
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 6,
                        offset: Offset(0, 3),
                      )
                    ],
                  ),
                  child: const Text(
                    'Assalamualaikum Fulan',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // 2. MENU KATEGORI IKON (Doa-doa, Zakat, Jadwal Sholat, Video Kajian)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 104, 164, 232), // Warna oranye lembut
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildMenuItem(
                      Icons.clean_hands,
                      'Doa-doa',
                      onTap: () {
                        DoaScreen.navigateTo(context);
                      },
                    ),
    
                    // --- TOMBOL ZAKAT DENGAN NAVIGASI ---
                    _buildMenuItem(
                      Icons.calculate,
                      'zakat',
                      onTap: () {
                        ZakatScreen.navigateTo(context);
                      },
                    ),
    
                    _buildMenuItem(
                      Icons.access_time_filled,
                      'Jadwal Sholat',
                      onTap: () {
                        JadwalSholatScreen.navigateTo(context);
                      },
                    ),

                    _buildMenuItem(
                      Icons.wifi_tethering, 
                      'Video Kajian',
                      onTap: () {
                        KajianScreen.navigateTo(context);
                      },
                    ),
                  ],
                )
              ),
            ),

            const SizedBox(height: 24),

            // 3. JUDUL BAGIAN: INSPIRASI
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Inspirasi',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(221, 93, 121, 231),
                ),
              ),
            ),

            const SizedBox(height: 12),

            // 4. BAGIAN INSPIRASI (GRID 2 KOLOM KODE SEBELUMNYA)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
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

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // Helper Widget untuk Tombol Menu Utama (dengan fungsionalitas onTap)
  Widget _buildMenuItem(IconData icon, String title, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: const Color(0xFF3F3D56),
            child: Icon(icon, color: Colors.white, size: 26),
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: 70,
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// --- WIDGET KARTU INSPIRASI (PERSEGI + ELEVATED BUTTON DETAIL) ---
class ImageCard extends StatelessWidget {
  final ImageItem item;

  const ImageCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Container(
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 79, 150, 232),
          borderRadius: BorderRadius.circular(16),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Gambar Persegi (1:1)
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

            // 2. Teks Nama Gambar & Elevated Button
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    item.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () {
                      // Navigasi ke Halaman Detail tanpa Scroll
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailScreen(item: item),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 0, 7, 70),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text('Detail'),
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

// --- HALAMAN DETAIL GAMBAR (TANPA SCROLL) ---
class DetailScreen extends StatelessWidget {
  final ImageItem item;

  const DetailScreen({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: Text(item.title),
        backgroundColor: const Color.fromARGB(255, 255, 255, 255),
        elevation: 0,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // Gambar mengisi sisa ruang layar tanpa scroll
              Expanded(
                child: Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.asset(
                      item.imageUrl,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(
                          Icons.broken_image,
                          size: 100,
                          color: Color.fromARGB(137, 255, 255, 255),
                        );
                      },
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // Judul Gambar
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
            ],
          ),
        ),
      ),
    );
  }
}