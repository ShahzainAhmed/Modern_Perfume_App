import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:modern_perfume_app/resources/app_colors.dart';
import 'package:modern_perfume_app/resources/app_typography.dart';

class HeadingText extends StatelessWidget {
  final String title1;
  final String title2;

  const HeadingText({
    super.key,
    required this.title1,
    required this.title2,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: "$title1 ",
              style: AppTypography.kExtraBold18
                  .copyWith(color: AppColors.kBlackColor),
            ),
            TextSpan(
              text: title2,
              style: AppTypography.kExtraLight18
                  .copyWith(color: AppColors.kBlackColor),
            )
          ],
        ),
      ),
    );
  }
}
