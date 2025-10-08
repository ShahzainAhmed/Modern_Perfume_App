import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:modern_perfume_app/resources/app_assets.dart';
import 'package:modern_perfume_app/resources/app_colors.dart';
import 'package:modern_perfume_app/resources/app_typography.dart';
import 'package:modern_perfume_app/view/home/widgets/heading_text.dart';
import 'package:modern_perfume_app/view/home/widgets/large_tiles.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(leading: Icon(Icons.menu), actions: []),
      body: Padding(
        padding: EdgeInsets.only(left: 20.w, top: 20.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Perfumes",
              style: AppTypography.kExtraBold28,
            ),
            Text(
              "Men & Women",
              style: AppTypography.kExtraLight28,
            ),
            SizedBox(height: 20.h),
            HeadingText(title1: "Featured", title2: "Collection"),
            SizedBox(height: 30.h),
            SizedBox(
              height: 240.h,
              child: ListView.separated(
                itemCount: 4,
                separatorBuilder: (context, index) => SizedBox(width: 20.w),
                scrollDirection: Axis.horizontal,
                physics: BouncingScrollPhysics(),
                itemBuilder: (context, index) {
                  return LargeTiles();
                },
              ),
            ),
            HeadingText(title1: "Popular", title2: "Products"),
            SizedBox(height: 20.h),
            Container(
              margin: EdgeInsets.only(right: 20.w),
              height: 100.h,
              width: Get.width,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20.r),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.kBlackColor.withAlpha(50),
                    offset: Offset(2, 5),
                    spreadRadius: 1,
                    blurRadius: 3,
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        AppAssets.perfume1,
                        height: 70.h,
                        fit: BoxFit.cover,
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "CHANCE FRAICHE",
                        style: AppTypography.kExtraBold14
                            .copyWith(color: AppColors.kBlackColor),
                      ),
                      Text(
                        "PARFUM SPRAY - 3.4 FL. OZ",
                        style: AppTypography.kBold10
                            .copyWith(color: AppColors.kGreyColor),
                      )
                    ],
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "\$138",
                        style: AppTypography.kExtraBold14
                            .copyWith(color: AppColors.kBlackColor),
                      ),
                      Text(
                        "PRIZE",
                        style: AppTypography.kBold12
                            .copyWith(color: AppColors.kPrimaryColor),
                      )
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
