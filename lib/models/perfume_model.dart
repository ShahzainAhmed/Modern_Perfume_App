import 'package:modern_perfume_app/resources/app_assets.dart';

class PerfumeModel {
  final String title;
  final String image;

  PerfumeModel({required this.title, required this.image});
}

List perfumeList = [
  PerfumeModel(title: "Perfume1", image: AppAssets.perfume1),
  PerfumeModel(title: "Perfume2", image: AppAssets.perfume2),
  PerfumeModel(title: "Perfume3", image: AppAssets.perfume3),
];
