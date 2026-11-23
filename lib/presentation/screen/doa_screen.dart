import 'package:flutter/material.dart';
import 'package:flutter_application_1/data/dummy/kategori_doa_data.dart';
import 'package:flutter_application_1/extention/kategori_doa_ext.dart';
import 'package:flutter_application_1/presentation/screen/card_doa.dart';
import 'package:flutter_application_1/presentation/screen/doa_list_screen.dart';

class DoaScreen extends StatelessWidget {
  static const String routeName = '/doa-screen';

  const DoaScreen({super.key});

  // Helper static method untuk navigasi dari Dashboard
  static void navigateTo(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        settings: const RouteSettings(name: routeName),
        builder: (context) => const DoaScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Kumpulan Doa',
        ),
        backgroundColor: const Color.fromARGB(255, 72, 132, 201),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          itemCount: doaCategoryData.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 12,
            mainAxisSpacing: 24,
          ),
          itemBuilder: (context, index) {
            final item = doaCategoryData[index];

            return Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: const Color.fromARGB(255, 112, 168, 253), // Warna Biru Tua
                  width: 1.5, // Ketebalan stroke
                ),
              ),
              child: CardDoa(
                image: item.category.image, 
                title: item.category.title, 
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DoaListScreen(category: item.category),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}