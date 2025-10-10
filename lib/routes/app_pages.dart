import 'package:get/get.dart';
import 'package:modern_perfume_app/routes/app_routes.dart';
import 'package:modern_perfume_app/view/detail/detail_screen.dart';
import 'package:modern_perfume_app/view/home/home_screen.dart';
import 'package:modern_perfume_app/view/onboarding/onboarding_screen.dart';
import 'package:modern_perfume_app/view/splash/splash_screen.dart';

class AppPages {
  AppPages._(); // private
  static var getPages = [
    GetPage(name: AppRoutes.homeScreen, page: () => const HomeScreen()),
    GetPage(name: AppRoutes.detailScreen, page: () => const DetailScreen()),
    GetPage(name: AppRoutes.onboardingScreen, page: () => const OnboardingScreen()),
    GetPage(name: AppRoutes.splashScreen, page: () => const SplashScreen()),
  ];
}
