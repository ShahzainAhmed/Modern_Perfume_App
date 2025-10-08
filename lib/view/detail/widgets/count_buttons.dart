import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:modern_perfume_app/resources/app_colors.dart';

class CountButtons extends StatelessWidget {
  final IconData icon;
  const CountButtons({super.key, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 22.h,
      width: 24.w,
      decoration: BoxDecoration(
        color: AppColors.kBlackColor,
        borderRadius: BorderRadius.circular(4.r),
      ),
      child: Center(
        child: Icon(Icons.add, color: AppColors.kWhiteColor),
      ),
    );
  }
}
