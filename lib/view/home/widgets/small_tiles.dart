import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:modern_perfume_app/models/perfume_model.dart';
import 'package:modern_perfume_app/resources/app_colors.dart';
import 'package:modern_perfume_app/resources/app_typography.dart';

class SmallTiles extends StatelessWidget {
  final VoidCallback onTap;
  final PerfumeModel perfumeModel;
  const SmallTiles({
    super.key,
    required this.perfumeModel,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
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
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    perfumeModel.image,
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
                    perfumeModel.title,
                    style: AppTypography.kExtraBold14
                        .copyWith(color: AppColors.kBlackColor),
                  ),
                  Text(
                    perfumeModel.subTitle,
                    style: AppTypography.kBold10
                        .copyWith(color: AppColors.kGreyColor),
                  )
                ],
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "\$${perfumeModel.price}",
                    style: AppTypography.kExtraBold14
                        .copyWith(color: AppColors.kBlackColor),
                  ),
                  Text(
                    "PRICE",
                    style: AppTypography.kBold12
                        .copyWith(color: AppColors.kPrimaryColor),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
