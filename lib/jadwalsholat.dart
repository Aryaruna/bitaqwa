import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';

class JadwalSholatScreen extends StatefulWidget {
  static const String routeName = '/jadwal-sholat';

  const JadwalSholatScreen({super.key});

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
  final String _idKota = '1301'; // ID Kota Jakarta Selatan
  final String _namaKota = 'Jakarta Selatan';

  Map<String, dynamic>? _jadwalSholat;
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _fetchJadwalSholat();
  }

  Future<void> _fetchJadwalSholat() async {
    final now = DateTime.now();
    final year = now.year;
    final month = DateFormat('MM').format(now);
    final day = DateFormat('dd').format(now);

    final url = Uri.parse(
      'https://api.myquran.com/v2/sholat/jadwal/$_idKota/$year/$month/$day',
    );

    try {
      final response = await http.get(url);
      
      if (!mounted) return; // Mencegah setState jika widget sudah ditutup

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        
        // Memastikan struktur data dari API valid
        if (data != null && data['status'] == true && data['data'] != null) {
          setState(() {
            _jadwalSholat = data['data']['jadwal'];
            _isLoading = false;
          });
        } else {
          setState(() {
            _errorMessage = 'Format data jadwal tidak valid.';
            _isLoading = false;
          });
        }
      } else {
        setState(() {
          _errorMessage = 'Gagal memuat data (Kode: ${response.statusCode}).';
          _isLoading = false;
        });
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage = 'Gagal terhubung ke internet. Periksa koneksi Anda.';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // Menggunakan try-catch untuk format tanggal agar tidak error lokal
    String tanggalFormatted = '';
    try {
      tanggalFormatted = DateFormat('EEEE, d MMMM yyyy', 'id_ID').format(DateTime.now());
    } catch (e) {
      tanggalFormatted = DateFormat('yyyy-MM-dd').format(DateTime.now());
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Jadwal Sholat'),
        backgroundColor: const Color.fromARGB(255, 104, 162, 232),
        elevation: 0,
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(color: Color.fromARGB(255, 104, 177, 232)),
            )
          : _errorMessage != null
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.error_outline, size: 48, color: Colors.red),
                        const SizedBox(height: 12),
                        Text(
                          _errorMessage!,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 14, color: Colors.black87),
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color.fromARGB(255, 104, 170, 232),
                          ),
                          onPressed: () {
                            setState(() {
                              _isLoading = true;
                              _errorMessage = null;
                            });
                            _fetchJadwalSholat();
                          },
                          child: const Text('Coba Lagi', style: TextStyle(color: Colors.white)),
                        ),
                      ],
                    ),
                  ),
                )
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 104, 155, 232),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          children: [
                            const Icon(
                              Icons.location_on,
                              color: Colors.white,
                              size: 32,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              _namaKota,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              tanggalFormatted,
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.white70,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      _buildWaktuCard('Imsak', _jadwalSholat?['imsak'] ?? '-'),
                      _buildWaktuCard('Subuh', _jadwalSholat?['subuh'] ?? '-'),
                      _buildWaktuCard('Terbit', _jadwalSholat?['terbit'] ?? '-'),
                      _buildWaktuCard('Dzuhur', _jadwalSholat?['dzuhur'] ?? '-'),
                      _buildWaktuCard('Ashar', _jadwalSholat?['ashar'] ?? '-'),
                      _buildWaktuCard('Maghrib', _jadwalSholat?['maghrib'] ?? '-'),
                      _buildWaktuCard('Isya', _jadwalSholat?['isya'] ?? '-'),
                    ],
                  ),
                ),
    );
  }

  Widget _buildWaktuCard(String namaSholat, String waktu) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                const Icon(Icons.access_time, color: Color.fromARGB(255, 104, 159, 232)),
                const SizedBox(width: 12),
                Text(
                  namaSholat,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            Text(
              waktu,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF3F3D56),
              ),
            ),
          ],
        ),
      ),
    );
  }
}