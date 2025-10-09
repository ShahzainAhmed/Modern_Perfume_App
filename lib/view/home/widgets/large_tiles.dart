import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:modern_perfume_app/models/perfume_model.dart';
import 'package:modern_perfume_app/resources/app_colors.dart';
import 'package:modern_perfume_app/resources/app_typography.dart';

class LargeTiles extends StatelessWidget {
  final VoidCallback onTap;
  final PerfumeModel perfumeModel;
  const LargeTiles(
      {super.key, required this.perfumeModel, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            height: 200.h,
            width: 200.w,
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
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Hero(
                  tag: perfumeModel.image,
                  child: Image.asset(
                    height: 140,
                    perfumeModel.image,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(height: 10.h),
                Text(
                  perfumeModel.title,
                  style: AppTypography.kExtraBold12
                      .copyWith(color: AppColors.kBlackColor),
                ),
                SizedBox(height: 2.h),
                Text(
                  perfumeModel.subTitle,
                  style: AppTypography.kBold10
                      .copyWith(color: AppColors.kGreyColor),
                )
              ],
            ),
          ),
        ),
      ],
    );
  }
}
