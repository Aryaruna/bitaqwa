import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class JadwalSholatScreen extends StatefulWidget {
  static const String routeName = '/jadwal-sholat';

  const JadwalSholatScreen({super.key});

  // Helper navigasi standar agar konsisten dengan screen lainnya
  static void navigateTo(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        settings: const RouteSettings(name: routeName),
        builder: (context) => const JadwalSholatScreen(),
      ),
    );
  }

  @override
  State<JadwalSholatScreen> createState() => _JadwalSholatScreenState();
}

class _JadwalSholatScreenState extends State<JadwalSholatScreen> {
  // Variabel data jadwal sholat (default awal sebelum data API selesai dimuat)
  Map<String, String> _jadwalSholat = {
    'Subuh': '04:15',
    'Dzuhur': '11:45',
    'Ashar': '15:05',
    'Maghrib': '18:10',
    'Isya': '19:20',
  };

  bool _isLoading = true;
  final String _lokasiKota = 'Karanganyar'; // Diset otomatis ke Karanganyar
  
  // Variabel untuk fitur Countdown
  String _sholatBerikutnya = '-';
  String _sisaWaktu = 'Menghitung waktu...';
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _ambilJadwalDariApi();
    
    // Jalankan timer setiap 1 detik untuk update hitung mundur secara real-time
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _hitungWaktuSholat();
    });
  }

  @override
  void dispose() {
    _timer?.cancel(); // Hentikan timer saat keluar dari halaman agar hemat memori
    super.dispose();
  }

  // Mengambil data jadwal sholat harian dari API Aladhan khusus untuk Karanganyar
  Future<void> _ambilJadwalDariApi() async {
    try {
      final url = Uri.parse(
        'https://api.aladhan.com/v1/timingsByCity?city=$_lokasiKota&country=Indonesia&method=20',
      );
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final timings = data['data']['timings'];

        if (mounted) {
          setState(() {
            _jadwalSholat = {
              'Subuh': _bersihkanFormatJam(timings['Fajr']),
              'Dzuhur': _bersihkanFormatJam(timings['Dhuhr']),
              'Ashar': _bersihkanFormatJam(timings['Asr']),
              'Maghrib': _bersihkanFormatJam(timings['Maghrib']),
              'Isya': _bersihkanFormatJam(timings['Isha']),
            };
            _isLoading = false;
          });
          // Langsung hitung ulang countdown setelah jadwal terbaru didapat
          _hitungWaktuSholat();
        }
      } else {
        if (mounted) {
          setState(() => _isLoading = false);
          _hitungWaktuSholat();
        }
      }
    } catch (e) {
      // Jika tidak ada internet, tetap jalankan countdown dengan jadwal default
      if (mounted) {
        setState(() => _isLoading = false);
        _hitungWaktuSholat();
      }
    }
  }

  // Membersihkan format jam dari API (misal "04:15 (WIB)" menjadi "04:15")
  String _bersihkanFormatJam(String rawTime) {
    return rawTime.split(' ')[0].trim();
  }

  // Logika menghitung sisa waktu menuju jadwal sholat berikutnya
  void _hitungWaktuSholat() {
    final now = DateTime.now();
    String sholatTarget = 'Subuh';
    DateTime? waktuTargetDateTime;

    for (var entry in _jadwalSholat.entries) {
      final parts = entry.value.split(':');
      final jam = int.parse(parts[0]);
      final menit = int.parse(parts[1]);

      final targetDateTime = DateTime(now.year, now.month, now.day, jam, menit);

      // Cari jadwal pertama yang waktunya masih di depan jam sekarang
      if (targetDateTime.isAfter(now)) {
        sholatTarget = entry.key;
        waktuTargetDateTime = targetDateTime;
        break;
      }
    }

    // Jika semua sholat hari ini sudah terlewat (lewat Isya), targetkan Subuh besok
    if (waktuTargetDateTime == null) {
      final parts = _jadwalSholat['Subuh']!.split(':');
      final jam = int.parse(parts[0]);
      final menit = int.parse(parts[1]);
      waktuTargetDateTime = DateTime(now.year, now.month, now.day + 1, jam, menit);
      sholatTarget = 'Subuh (Besok)';
    }

    final selisih = waktuTargetDateTime.difference(now);
    final jamSisa = selisih.inHours;
    final menitSisa = selisih.inMinutes % 60;
    final detikSisa = selisih.inSeconds % 60;

    if (mounted) {
      setState(() {
        _sholatBerikutnya = sholatTarget;
        if (jamSisa > 0) {
          _sisaWaktu = '$jamSisa jam $menitSisa menit lagi';
        } else if (menitSisa > 0) {
          _sisaWaktu = '$menitSisa menit $detikSisa detik lagi';
        } else {
          _sisaWaktu = '$detikSisa detik lagi';
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Jadwal Sholat Karanganyar'),
        backgroundColor: const Color.fromARGB(255, 104, 155, 232),
        elevation: 0,
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(color: Color.fromARGB(255, 104, 149, 232)),
            )
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Kartu Banner Countdown Waktu Sholat Berikutnya
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 237, 247, 255),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: const Color.fromARGB(255, 104, 155, 232),
                        width: 1.5,
                      ),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.location_on,
                              size: 16,
                              color: Color.fromARGB(255, 104, 187, 232),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              'Wilayah $_lokasiKota, Jawa Tengah',
                              style: const TextStyle(
                                fontSize: 13,
                                color: Colors.black54,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          'Menuju Waktu Sholat Berikutnya',
                          style: TextStyle(fontSize: 14, color: Colors.grey),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _sholatBerikutnya,
                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: Color.fromARGB(255, 104, 191, 232),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: const Color.fromARGB(255, 104, 159, 232),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            _sisaWaktu,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Jadwal Sholat Hari Ini',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Daftar 5 Waktu Sholat
                  Expanded(
                    child: ListView(
                      children: _jadwalSholat.entries.map((entry) {
                        final bool isNext = _sholatBerikutnya.startsWith(entry.key);

                        return Card(
                          margin: const EdgeInsets.only(bottom: 10),
                          color: isNext ? const Color(0xFFFFF3ED) : Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                            side: isNext
                                ? const BorderSide(color: Color.fromARGB(255, 104, 179, 232), width: 1)
                                : BorderSide.none,
                          ),
                          elevation: 1.5,
                          child: ListTile(
                            leading: Icon(
                              Icons.access_time_filled_rounded,
                              color: isNext ? const Color.fromARGB(255, 104, 164, 232) : Colors.grey,
                            ),
                            title: Text(
                              entry.key,
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: isNext ? const Color.fromARGB(255, 104, 149, 232) : Colors.black87,
                              ),
                            ),
                            trailing: Text(
                              entry.value,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: isNext ? const Color.fromARGB(255, 104, 181, 232) : Colors.black87,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}