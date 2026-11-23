import 'package:flutter_application_1/enum/kategori_doa_enum.dart';

extension DoaCategoryExtension on DoaCategory {
  String get title {
    switch (this) {
      case DoaCategory.makananMinuman:
        return "Makanan & Minuman";

      case DoaCategory.pagiMalam:
        return "Pagi & Malam";

      case DoaCategory.rumah:
        return "Rumah";

      case DoaCategory.perjalanan:
        return "Perjalanan";
 
      case DoaCategory.sholat:
        return "Sholat";

      case DoaCategory.etikaBaik:
        return "Etika Baik";
    }
  }

  String get image {
    switch (this) {
      case DoaCategory.makananMinuman:
        return "gambar/makanminum.png";

      case DoaCategory.pagiMalam:
        return "gambar/tidur.png";

      case DoaCategory.rumah:
        return "gambar/rumah.png";

      case DoaCategory.perjalanan:
        return "gambar/perjalanan.png";

      case DoaCategory.sholat:
        return "gambar/sholat.png";

      case DoaCategory.etikaBaik:
        return "gambar/etikabaik.png";
    }
  }
}
