import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:modern_perfume_app/models/perfume_model.dart';
import 'package:modern_perfume_app/resources/app_assets.dart';
import 'package:modern_perfume_app/resources/app_colors.dart';
import 'package:modern_perfume_app/resources/app_typography.dart';

class LargeTiles extends StatelessWidget {
  final PerfumeModel perfumeModel;
  const LargeTiles({super.key, required this.perfumeModel});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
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
              Image.asset(
                height: 140,
                perfumeModel.image,
                fit: BoxFit.cover,
              ),
              Text(
                "CHANCE FRAICHE",
                style: AppTypography.kExtraBold14
                    .copyWith(color: AppColors.kBlackColor),
              ),
              Text(
                "PARFUM SPRAY - 3.4 FL. OZ",
                style:
                    AppTypography.kBold10.copyWith(color: AppColors.kGreyColor),
              )
            ],
          ),
        ),
      ],
    );
  }
}
