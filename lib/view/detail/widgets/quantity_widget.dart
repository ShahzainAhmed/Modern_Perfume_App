import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:modern_perfume_app/resources/app_colors.dart';
import 'package:modern_perfume_app/resources/app_typography.dart';

class QuantityCounter extends StatefulWidget {
  const QuantityCounter({super.key});

  @override
  State<QuantityCounter> createState() => QuantityCounterState();
}

class QuantityCounterState extends State<QuantityCounter> {
  int quantity = 1;
  @override
  Widget build(BuildContext context) {
    return Column(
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
                  child: Icon(Icons.add, color: AppColors.kWhiteColor),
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
                  child: Icon(Icons.remove, color: AppColors.kWhiteColor),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
