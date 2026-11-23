import 'package:flutter_application_1/data/dummy/doa_data.dart';
import 'package:flutter_application_1/enum/kategori_doa_enum.dart';
import 'package:flutter_application_1/presentation/screen/detail_doa_screen.dart';
import 'package:flutter/material.dart';

class DoaListScreen extends StatelessWidget {
  final DoaCategory category;

  const DoaListScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    final doaList = doaData[category] ?? [];

    return Scaffold(
      backgroundColor: Colors.blue[50],
      appBar: AppBar(),
      body: ListView.builder(
        itemCount: doaList.length,
        itemBuilder: (context, index) {
          final doa = doaList[index];

          return Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 12.0,
            ),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 244, 244, 244),
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: const Color.fromARGB(255, 109, 182, 235),
                    blurRadius: 3.0,
                    spreadRadius: 1.0,
                  ),
                ],
              ),
              child: ListTile(
                leading: Image.asset(doa.image),
                title: Text(
                  doa.title,
                  style: const TextStyle(fontFamily: "PoppinsMedium"),
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DetailDoaScreen(
                        title: doa.title,
                        arabicText: doa.arabicText,
                        translation: doa.translation,
                        reference: doa.reference,
                      ),
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}