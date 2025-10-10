import 'package:flutter/material.dart';
import 'package:modern_perfume_app/resources/app_assets.dart';
import 'package:modern_perfume_app/resources/app_colors.dart';

class BackgroundWidget extends StatelessWidget {
  final Widget? child;
  const BackgroundWidget({super.key, this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.kWhiteColor,
        image: DecorationImage(
          image: AssetImage(AppAssets.background),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
            Colors.white.withAlpha(100),
            BlendMode.lighten,
          ),
        ),
      ),
      child: child,
    );
  }
}
