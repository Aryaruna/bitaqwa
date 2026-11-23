import 'package:flutter/material.dart';

// Import screen dari berkas terpisah
import 'dashboard.dart';
import 'zakat.dart';
import 'jadwalsholat.dart';
import 'package:flutter_application_1/presentation/screen/doa_screen.dart';
import 'package:flutter_application_1/presentation/screen/kajian_screen.dart';
void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bitaqwa App',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Poppins', // Sesuaikan jika ada custom font
      ),
      home: const DashboardScreen(),
      // Mendaftarkan static route dari masing-masing screen
      routes: {
        ZakatScreen.routeName: (context) => const ZakatScreen(),
        JadwalSholatScreen.routeName: (context) => const JadwalSholatScreen(),
        DoaScreen.routeName:(context) => const DoaScreen(),
        KajianScreen.routeName: (context) => const KajianScreen(),
      },
    );
  }
}