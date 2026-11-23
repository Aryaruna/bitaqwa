import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart'; // Opsional, atau kita gunakan fungsi bawaan

class KajianDetailScreen extends StatelessWidget {
  final String title;
  final String penceramah;
  final String durasi;
  final String videoUrl;

  const KajianDetailScreen({
    super.key,
    required this.title,
    required this.penceramah,
    required this.durasi,
    required this.videoUrl,
  });

  // Fungsi sederhana untuk membuka link YouTube di HP/Browser
  Future<void> _bukaVideoYouTube(BuildContext context) async {
    final Uri url = Uri.parse(videoUrl);
    try {
      // Membuka aplikasi YouTube atau browser secara langsung
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Tidak dapat membuka link video.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: const Color.fromARGB(255, 104, 164, 232),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Banner / Kotak Thumbnail Interaktif
            Container(
              height: 200,
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 237, 247, 255),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color.fromARGB(255, 104, 155, 232), width: 1.5),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.play_circle_fill_rounded,
                    size: 64,
                    color: Color.fromARGB(255, 104, 168, 232),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Tonton Video Kajian via YouTube',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF3F3D56),
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    '(Pastikan terhubung ke internet / WiFi)',
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 104, 166, 232),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () => _bukaVideoYouTube(context),
                    icon: const Icon(Icons.open_in_new),
                    label: const Text(
                      'Buka di YouTube',
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Penceramah: $penceramah',
              style: const TextStyle(fontSize: 15, color: Colors.grey),
            ),
            const SizedBox(height: 4),
            Text(
              'Durasi: $durasi',
              style: const TextStyle(
                fontSize: 14,
                color: Color.fromARGB(255, 104, 164, 232),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}