import 'package:modern_perfume_app/resources/app_assets.dart';

class PerfumeModel {
  final String title;
  final String subTitle;
  final String description;
  final String price;
  final String image;

  PerfumeModel({
    required this.title,
    required this.subTitle,
    required this.description,
    required this.price,
    required this.image,
  });
}

List perfumeList = [
  PerfumeModel(
    title: "CHANEL Chance",
    subTitle: "Eau de Parfum Spray",
    description: "CHANEL Chance is a radiant and energetic fragrance, blending lively citrus top notes with delicate jasmine and pink pepper, layered over a warm, sensual base of patchouli and amber. It evokes a sense of optimism, spontaneity, and elegance, perfect for women who embrace every moment with confidence.",
    price: "114",
    image: AppAssets.perfume1,
  ),
  PerfumeModel(
    title: "CHANEL Égoïste",
    subTitle: "Eau de Toilette Spray",
    description: "CHANEL Égoïste is a daring and sophisticated fragrance for men, combining rich, spicy notes of coriander and rosewood with a warm, woody base of sandalwood and vanilla. It embodies confidence, individuality, and charisma, making it the perfect choice for evenings or moments when you want to leave a lasting impression.",
    price: "112",
    image: AppAssets.perfume2,
  ),
  PerfumeModel(
    title: "CHANEL N°5",
    subTitle: "Eau de Parfum Spray",
    description: "CHANEL N°5 is the iconic fragrance of timeless elegance, featuring a harmonious blend of aldehydes, jasmine, rose, and ylang-ylang, resting on a base of sandalwood and vanilla. It exudes sophistication, femininity, and allure, making it a signature scent that has captivated generations of women around the world.",
    price: "176",
    image: AppAssets.perfume3,
  ),
];
