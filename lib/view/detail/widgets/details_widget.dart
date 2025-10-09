import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:modern_perfume_app/resources/app_colors.dart';
import 'package:modern_perfume_app/resources/app_typography.dart';

class DetailsWidget extends StatelessWidget {
  final List<String> details; // List of detail strings
  const DetailsWidget({super.key, required this.details});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Details", style: AppTypography.kExtraBold12),
          SizedBox(height: 10.h),
          ...details.map((detail) => Row(
                children: [
                  CircleAvatar(
                    radius: 3.r,
                    backgroundColor: AppColors.kPrimaryColor,
                  ),
                  SizedBox(width: 10.w),
                  Text(
                    detail,
                    style: AppTypography.kLight10
                        .copyWith(color: AppColors.kBlackColor),
                  ),
                ],
              )),
        ],
      ),
    );
  }
}
