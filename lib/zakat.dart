import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ZakatScreen extends StatefulWidget {
  // Static route name sebagai pengenal rute
  static const String routeName = '/zakat';

  const ZakatScreen({super.key});

  // Static helper method untuk navigasi langsung dari DashboardScreen atau screen lain
  static void navigateTo(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        settings: const RouteSettings(name: routeName),
        builder: (context) => const ZakatScreen(),
      ),
    );
  }

  @override
  State<ZakatScreen> createState() => _ZakatScreenState();
}

class _ZakatScreenState extends State<ZakatScreen> {
  // Controller untuk input teks
  final TextEditingController _hartaController = TextEditingController();
  final TextEditingController _hutangController = TextEditingController();

  // Harga Emas per gram (Estimasi acuan nisab)
  final double _hargaEmasPerGram = 1100000; // Contoh: Rp 1.100.000 / gram
  
  double _zakatWajib = 0;
  double _hartaBersih = 0;
  bool _sudahNisab = false;
  bool _sudahHitung = false;

  // Format Angka ke Rupiah
  String _formatRupiah(double number) {
    final currencyFormatter = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    );
    return currencyFormatter.format(number);
  }

  void _hitungZakat() {
    FocusScope.of(context).unfocus(); // Menutup keyboard

    double totalHarta = double.tryParse(_hartaController.text.replaceAll('.', '').replaceAll(',', '')) ?? 0;
    double totalHutang = double.tryParse(_hutangController.text.replaceAll('.', '').replaceAll(',', '')) ?? 0;

    // Harta bersih yang dikenakan zakat
    double hartaBersih = totalHarta - totalHutang;
    if (hartaBersih < 0) hartaBersih = 0;

    // Batas Nisab = 85 gram Emas
    double nisab = 85 * _hargaEmasPerGram;

    setState(() {
      _sudahHitung = true;
      _hartaBersih = hartaBersih;

      if (hartaBersih >= nisab) {
        _sudahNisab = true;
        _zakatWajib = hartaBersih * 0.025; // Zakat 2.5%
      } else {
        _sudahNisab = false;
        _zakatWajib = 0;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    double nisabNominal = 85 * _hargaEmasPerGram;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kalkulator Zakat Maal'),
        backgroundColor: const Color.fromARGB(255, 104, 177, 232),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Informational Card mengenai Nisab
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 237, 250, 255),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color.fromARGB(255, 104, 174, 232)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Syarat Nisab Zakat Maal:',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Setara 85 Gram Emas (${_formatRupiah(nisabNominal)})',
                    style: const TextStyle(fontSize: 13, color: Colors.black87),
                  ),
                  const Text(
                    'Kadar Zakat: 2.5%',
                    style: TextStyle(fontSize: 13, color: Colors.black87),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Input Total Harta
            TextField(
              controller: _hartaController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Total Harta / Tabungan (Rp)',
                hintText: 'Contoh: 100000000',
                prefixText: 'Rp ',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Input Hutang / Kewajiban
            TextField(
              controller: _hutangController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Hutang / Jangka Pendek (Rp)',
                hintText: 'Contoh: 5000000',
                prefixText: 'Rp ',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Tombol Hitung Zakat
            ElevatedButton(
              onPressed: _hitungZakat,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 104, 194, 232),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text(
                'Hitung Zakat',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ),

            const SizedBox(height: 24),

            // Result Card
            if (_sudahHitung)
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: _sudahNisab ? Colors.green[50] : Colors.amber[50],
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: _sudahNisab ? Colors.green : Colors.amber,
                  ),
                ),
                child: Column(
                  children: [
                    Text(
                      _sudahNisab
                          ? 'Wajib Membayar Zakat'
                          : 'Belum Wajib Zakat',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: _sudahNisab ? Colors.green[800] : Colors.amber[900],
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Harta Bersih: ${_formatRupiah(_hartaBersih)}',
                      style: const TextStyle(fontSize: 14, color: Colors.black87),
                    ),
                    const Divider(height: 20),
                    const Text(
                      'Jumlah Zakat yang Harus Dibayar:',
                      style: TextStyle(fontSize: 13, color: Colors.grey),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      _formatRupiah(_zakatWajib),
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: _sudahNisab ? Colors.green[700] : Colors.black54,
                      ),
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