import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CarouselButtons extends StatelessWidget {
  final Color color;
  final Icon icon;
  final VoidCallback onTap;

  const CarouselButtons({
    super.key,
    required this.onTap,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 30.h,
      width: 35.w,
      decoration: BoxDecoration(
          color: color, borderRadius: BorderRadius.circular(10.r)),
      child: IconButton(
        padding: EdgeInsets.zero,
        alignment: Alignment.center,
        onPressed: onTap,
        icon: icon,
      ),
    );
  }
}
