import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:modern_perfume_app/resources/app_assets.dart';
import 'package:modern_perfume_app/resources/app_colors.dart';
import 'package:modern_perfume_app/resources/app_typography.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  int quantity = 01;
  @override
  Widget build(BuildContext context) {
    var perfumeData = Get.arguments;
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppAssets.background),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
            Colors.white.withAlpha(100),
            BlendMode.lighten,
          ),
        ),
      ),
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: () => Get.back(),
            icon: Icon(Icons.arrow_back_ios_new),
          ),
          actions: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: IconButton(
                onPressed: () {},
                icon: Icon(Icons.favorite_outline),
              ),
            )
          ],
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Image.asset(
                  perfumeData.image,
                  height: 260.h,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(height: 30.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    perfumeData.title,
                    style: AppTypography.kExtraBold20,
                  ),
                  Text(
                    "\$${perfumeData.price}",
                    style: AppTypography.kExtraBold18,
                  )
                ],
              ),
              SizedBox(height: 6.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    perfumeData.subTitle,
                    style: AppTypography.kBold12.copyWith(
                        color: AppColors.kGreyColor, letterSpacing: 0),
                  ),
                  Text(
                    "PRICE",
                    style: AppTypography.kExtraBold12.copyWith(
                        color: AppColors.kPrimaryColor, letterSpacing: 0),
                  )
                ],
              ),
              SizedBox(height: 20.h),
              Text(
                perfumeData.description,
                style: AppTypography.kMedium10
                    .copyWith(color: AppColors.kBlackColor),
              ),
              SizedBox(height: 20.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Quantity", style: AppTypography.kExtraBold12),
                      SizedBox(height: 10.h),
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                quantity++;
                              });
                            },
                            child: Container(
                              height: 22.h,
                              width: 24.w,
                              decoration: BoxDecoration(
                                color: AppColors.kBlackColor,
                                borderRadius: BorderRadius.circular(4.r),
                              ),
                              child: Center(
                                child: Icon(Icons.add,
                                    color: AppColors.kWhiteColor),
                              ),
                            ),
                          ),
                          SizedBox(width: 10.w),
                          Text(
                            quantity.toString().padLeft(2, '0'),
                            style: AppTypography.kBold14,
                          ),
                          SizedBox(width: 10.w),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                if (quantity > 1) quantity--;
                              });
                            },
                            child: Container(
                              height: 22.h,
                              width: 24.w,
                              decoration: BoxDecoration(
                                color: AppColors.kPrimaryColor,
                                borderRadius: BorderRadius.circular(4.r),
                              ),
                              child: Center(
                                child: Icon(Icons.remove,
                                    color: AppColors.kWhiteColor),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Text("Details", style: AppTypography.kExtraBold12),
                    ],
                  )
                ],
              ),
            ],
          ),
        ),
        bottomSheet: Container(
          height: Get.height / 9.9,
          decoration: BoxDecoration(
            color: AppColors.kBlackColor,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20.r),
              topRight: Radius.circular(20.r),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.shopping_bag_outlined,
                color: AppColors.kPrimaryColor,
                size: 24.sp,
              ),
              SizedBox(width: 10.w),
              Text(
                "ADD TO CART",
                style: AppTypography.kBold14
                    .copyWith(color: AppColors.kWhiteColor, letterSpacing: 0),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
