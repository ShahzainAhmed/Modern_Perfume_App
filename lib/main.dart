import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:modern_perfume_app/resources/app_themes.dart';
import 'package:modern_perfume_app/routes/app_pages.dart';
import 'package:modern_perfume_app/routes/app_routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      builder: (context, child) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Modern Perfume App',
          theme: AppThemes.defaultTheme,
          getPages: AppPages.getPages,
          initialRoute: AppRoutes.splashScreen,
        );
      },
    );
  }
}
