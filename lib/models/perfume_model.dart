import 'package:modern_perfume_app/resources/app_assets.dart';

class PerfumeModel {
  final String title;
  final String subTitle;
  final String price;
  final String image;

  PerfumeModel({
    required this.title,
    required this.subTitle,
    required this.price,
    required this.image,
  });
}

List perfumeList = [
  PerfumeModel(
    title: "CHANEL Chance",
    subTitle: "Eau de Parfum Spray",
    price: "114",
    image: AppAssets.perfume1,
  ),
  PerfumeModel(
    title: "CHANEL Égoïste",
    subTitle: "Eau de Toilette Spray",
    price: "112",
    image: AppAssets.perfume2,
  ),
  PerfumeModel(
    title: "CHANEL N°5",
    subTitle: "Eau de Parfum Spray",
    price: "176",
    image: AppAssets.perfume3,
  ),
];
