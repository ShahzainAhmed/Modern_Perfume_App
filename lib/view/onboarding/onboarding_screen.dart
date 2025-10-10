import 'package:animate_do/animate_do.dart' hide Bounce;
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:modern_perfume_app/resources/app_assets.dart';
import 'package:modern_perfume_app/resources/app_colors.dart';
import 'package:modern_perfume_app/resources/app_typography.dart';
import 'package:modern_perfume_app/routes/app_routes.dart';
import 'package:modern_perfume_app/widgets/background_widget.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BackgroundWidget(
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 0.w, vertical: 0.h),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                FadeInDown(
                  duration: const Duration(milliseconds: 1000),
                  child: Image.asset(
                    AppAssets.appLogo,
                    height: 60.h,
                    fit: BoxFit.cover,
                  ),
                ),
                Expanded(
                  // height: 500.h,
                  child: Stack(
                    children: [
                      Positioned(
                        bottom: 250,
                        left: -90,
                        child: FadeInUp(
                          duration: const Duration(milliseconds: 1000),
                          child: Image.asset(
                            AppAssets.perfume2,
                            height: 300.h,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Positioned(
                        top: 150,
                        right: -90,
                        child: FadeInDown(
                          duration: const Duration(milliseconds: 1100),
                          child: Image.asset(
                            AppAssets.perfume1,
                            height: 320.h,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 30,
                        right: 0,
                        left: 0,
                        child: FadeInDown(
                          duration: const Duration(milliseconds: 1300),
                          child: Text(
                            "Luxury begins with a fragrance",
                            style: AppTypography.kBold16.copyWith(
                              color: AppColors.kBlackColor,
                              fontStyle: FontStyle.italic,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      )
                    ],
                  ),
                ),
                FadeInUp(
                  duration: const Duration(milliseconds: 1200),
                  child: Bounce(
                    duration: const Duration(milliseconds: 200),
                    onTap: () => Get.offAllNamed(AppRoutes.homeScreen),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 50.w),
                      child: Container(
                        height: 45.h,
                        width: Get.width,
                        decoration: BoxDecoration(
                          color: AppColors.kBlackColor,
                          borderRadius: BorderRadius.circular(35.r),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.kBlackColor.withOpacity(0.2),
                              offset: const Offset(0, 6),
                              blurRadius: 10,
                            ),
                          ],
                        ),
                        child: Center(
                          child: Text(
                            "Get Started",
                            style: AppTypography.kBold14.copyWith(
                              color: AppColors.kWhiteColor,
                              letterSpacing: 0.8,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
