import 'package:flutter/material.dart';
import 'package:modern_perfume_app/resources/app_assets.dart';

class PerfumeModel {
  final String title;
  final String subTitle;
  final String description;
  final String price;
  final String size;
  final String image;

  PerfumeModel({
    required this.title,
    required this.subTitle,
    required this.description,
    required this.price,
    required this.size,
    required this.image,
  });
}

List<Widget> carouselSliderItems = [
  Image.asset(AppAssets.perfume1),
  Image.asset(AppAssets.perfume2),
  Image.asset(AppAssets.perfume3),
  Image.asset(AppAssets.perfume4),
  Image.asset(AppAssets.perfume5),
  Image.asset(AppAssets.perfume6),
  Image.asset(AppAssets.perfume7),
];

List<PerfumeModel> perfumeList = [
  PerfumeModel(
    title: "CHANEL Chance",
    subTitle: "Eau de Parfum Spray",
    description:
        "CHANEL Chance is a radiant and energetic fragrance, blending lively citrus top notes with delicate jasmine and pink pepper, layered over a warm, sensual base of patchouli and amber. It evokes a sense of optimism, spontaneity, and elegance, perfect for women who embrace every moment with confidence.",
    price: "114",
    size: "100 ml",
    image: AppAssets.perfume1,
  ),
  PerfumeModel(
    title: "CHANEL Égoïste",
    subTitle: "Eau de Toilette Spray",
    description:
        "CHANEL Égoïste is a daring and sophisticated fragrance for men, combining rich, spicy notes of coriander and rosewood with a warm, woody base of sandalwood and vanilla. It embodies confidence, individuality, and charisma, making it the perfect choice for evenings or moments when you want to leave a lasting impression.",
    price: "112",
    size: "200 ml",
    image: AppAssets.perfume2,
  ),
  PerfumeModel(
    title: "CHANEL N°5",
    subTitle: "Eau de Parfum Spray",
    description:
        "CHANEL N°5 is the iconic fragrance of timeless elegance, featuring a harmonious blend of aldehydes, jasmine, rose, and ylang-ylang, resting on a base of sandalwood and vanilla. It exudes sophistication, femininity, and allure, making it a signature scent that has captivated generations of women around the world.",
    price: "176",
    size: "120 ml",
    image: AppAssets.perfume3,
  ),
  PerfumeModel(
    title: "Guess 1981",
    subTitle: "Eau de Parfum Spray",
    description:
        "Guess 1981 is a vibrant and fresh fragrance, combining fruity notes with subtle floral undertones. It offers a youthful, energetic, and confident aroma perfect for everyday wear.",
    price: "114",
    size: "220 ml",
    image: AppAssets.perfume4,
  ),
  PerfumeModel(
    title: "Dunhill Desire",
    subTitle: "Eau de Toilette Spray",
    description:
        "Dunhill Desire is a sophisticated scent for men, featuring rich woody and spicy notes. It exudes elegance, confidence, and charm, ideal for evenings and special occasions.",
    price: "112",
    size: "140 ml",
    image: AppAssets.perfume5,
  ),
  PerfumeModel(
    title: "Fa'Ra Pour",
    subTitle: "Eau de Parfum Spray",
    description:
        "Fa'Ra Pour is a luxurious fragrance that blends floral and musky notes, creating a refined and captivating aroma. Perfect for those who enjoy a signature scent with elegance and allure.",
    price: "176",
    size: "180 ml",
    image: AppAssets.perfume6,
  ),
  PerfumeModel(
    title: "Fa'Ra Ocean",
    subTitle: "Eau de Parfum Spray",
    description:
        "Fa'Ra Ocean is a fresh and invigorating scent inspired by the sea, with aquatic and citrus notes that bring energy and clarity. Ideal for daily wear and outdoor adventures.",
    price: "182",
    size: "120 ml",
    image: AppAssets.perfume7,
  )
];
