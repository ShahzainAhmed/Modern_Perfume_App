import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:modern_perfume_app/models/perfume_model.dart';
import 'package:modern_perfume_app/resources/app_assets.dart';
import 'package:modern_perfume_app/resources/app_colors.dart';
import 'package:modern_perfume_app/resources/app_typography.dart';
import 'package:modern_perfume_app/routes/app_routes.dart';
import 'package:modern_perfume_app/view/home/widgets/heading_text.dart';
import 'package:modern_perfume_app/view/home/widgets/large_tiles.dart';
import 'package:modern_perfume_app/view/home/widgets/small_tiles.dart';
import 'package:modern_perfume_app/widgets/background_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BackgroundWidget(
      child: Scaffold(
        appBar: AppBar(
          leading: Icon(Icons.menu),
          actions: [
            Padding(
              padding: EdgeInsets.only(right: 20.w),
              child: Container(
                height: 30.h,
                width: 30.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5.r),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.kBlackColor.withAlpha(30),
                      offset: Offset(0, 5),
                      blurRadius: 3,
                      spreadRadius: 2,
                    )
                  ],
                  color: AppColors.kTransparentColor,
                  image: DecorationImage(
                    image: AssetImage(AppAssets.profilePic),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ],
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Text(
                  "Perfumes",
                  style: AppTypography.kExtraBold28,
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Text(
                  "Men & Women",
                  style: AppTypography.kExtraLight28,
                ),
              ),
              SizedBox(height: 20.h),
              HeadingText(title1: "Featured", title2: "Collection"),
              SizedBox(height: 30.h),
              SizedBox(
                height: 240.h,
                child: ListView.separated(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  itemCount: perfumeList.length,
                  separatorBuilder: (context, index) => SizedBox(width: 20.w),
                  scrollDirection: Axis.horizontal,
                  physics: BouncingScrollPhysics(),
                  itemBuilder: (context, index) {
                    return LargeTiles(
                      perfumeModel: perfumeList[index],
                      onTap: () => Get.toNamed(
                        AppRoutes.detailScreen,
                        arguments: {
                          'list': perfumeList, // the full list
                          'initialIndex': index, // the tapped perfume index
                        },
                      ),
                    );
                  },
                ),
              ),
              HeadingText(title1: "Popular", title2: "Products"),
              SizedBox(height: 20.h),
              ListView.separated(
                shrinkWrap: true,
                padding: EdgeInsets.only(left: 20.w, right: 20.w, bottom: 50.h),
                itemCount: perfumeList.length,
                separatorBuilder: (context, index) => SizedBox(height: 20.w),
                scrollDirection: Axis.vertical,
                physics: BouncingScrollPhysics(),
                itemBuilder: (context, index) {
                  final reversedList = perfumeList.reversed.toList();
                  return SmallTiles(
                    perfumeModel: perfumeList.reversed.toList()[index],
                    onTap: () => Get.toNamed(
                      AppRoutes.detailScreen,
                      arguments: {
                        'list': reversedList, // the full list
                        'initialIndex': index,
                      },
                    ),
                  );
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
