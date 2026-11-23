import 'package:flutter/material.dart';
import 'kajian_detail_screen.dart';

class KajianScreen extends StatefulWidget {
  static const String routeName = '/kajian-online';

  const KajianScreen({super.key});

  static void navigateTo(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        settings: const RouteSettings(name: routeName),
        builder: (context) => const KajianScreen(),
      ),
    );
  }

  @override
  State<KajianScreen> createState() => _KajianScreenState();
}

class _KajianScreenState extends State<KajianScreen> {
  // Daftar kajian menggunakan final dengan link YouTube asli yang Anda berikan
  final List daftarKajian = const [
    {
      'title': 'Kajian Shubuh Tokyo: Hikmah Shubuh & Fajar',
      'penceramah': 'Ustadz Adi Hidayat, Lc., M.A.',
      'durasi': '55 Menit',
      'videoUrl': 'https://www.youtube.com/watch?v=gr3drhjqWLA',
    },
    {
      'title': '[Kajian Musawarah] Cara Agar Selalu Ditolong Allah',
      'penceramah': 'Ustadz Adi Hidayat, Lc., M.A.',
      'durasi': '14 Menit',
      'videoUrl': 'https://www.youtube.com/watch?v=kHTreZpIdRM',
    },
    {
      'title': 'Kajian Islam: Hakikat Kehidupan Dunia',
      'penceramah': 'Ustadz Abdullah Zaen, Lc., MA',
      'durasi': '50 Menit',
      'videoUrl': 'https://www.youtube.com/watch?v=dHCssWWIv2U',
    },
    {
      'title': 'Kajian Islam: Saat Semua Dipertanggungjawabkan',
      'penceramah': 'Ustadz Abdullah Zaen, Lc., MA',
      'durasi': '50 Menit',
      'videoUrl': 'https://www.youtube.com/watch?v=cQbuJ8D3HfA',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kajian Online & Video'),
        backgroundColor: const Color.fromARGB(255, 104, 164, 232),
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: daftarKajian.length,
        itemBuilder: (context, index) {
          final Map<String, String> kajian = daftarKajian[index];
          
          final String title = kajian['title'] ?? '';
          final String penceramah = kajian['penceramah'] ?? '';
          final String durasi = kajian['durasi'] ?? '';
          final String videoUrl = kajian['videoUrl'] ?? '';

          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 2,
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () {
                // Navigasi standar yang Anda pelajari untuk membuka detail pemutar video
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => KajianDetailScreen(
                      title: title,
                      penceramah: penceramah,
                      durasi: durasi,
                      videoUrl: videoUrl,
                    ),
                  ),
                );
              },
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Row(
                  children: [
                    Container(
                      width: 90,
                      height: 70,
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 237, 247, 255),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.play_circle_fill_rounded,
                          color: Color.fromARGB(255, 104, 145, 232),
                          size: 40,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            penceramah,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              const Icon(
                                Icons.access_time,
                                size: 12,
                                color: Color.fromARGB(255, 104, 164, 232),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                durasi,
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: Color.fromARGB(255, 104, 181, 232),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}