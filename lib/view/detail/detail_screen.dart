// ignore_for_file: unused_field

import 'package:bounce/bounce.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:modern_perfume_app/models/perfume_model.dart';
import 'package:modern_perfume_app/resources/app_colors.dart';
import 'package:modern_perfume_app/resources/app_typography.dart';
import 'package:modern_perfume_app/view/detail/widgets/carousel_buttons.dart';
import 'package:modern_perfume_app/view/detail/widgets/details_widget.dart';
import 'package:modern_perfume_app/widgets/background_widget.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  final CarouselSliderController _controller = CarouselSliderController();
  int quantity = 01;
  late List<PerfumeModel> perfumeList;
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    final args = Get.arguments;
    perfumeList = args['list'];
    _currentIndex = args['initialIndex'];
  }

  var perfumeData = Get.arguments;

  @override
  Widget build(BuildContext context) {
    final currentPerfume = perfumeList[_currentIndex];
    return BackgroundWidget(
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
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CarouselButtons(
                    onTap: () {
                      _controller.previousPage();
                    },
                    color: AppColors.kBlackColor,
                    icon: const Icon(
                      Icons.arrow_back_ios_new,
                      color: AppColors.kWhiteColor,
                    ),
                  ),
                  Expanded(
                    child: SizedBox(
                      height: 240.h,
                      child: CarouselSlider(
                        carouselController: _controller,
                        items: carouselSliderItems,
                        options: CarouselOptions(
                            height: double.maxFinite,
                            enlargeCenterPage: true,
                            enableInfiniteScroll: true,
                            initialPage: _currentIndex,
                            onPageChanged: (index, reason) {
                              setState(() {
                                _currentIndex = index;
                              });
                            }),
                      ),
                    ),
                  ),
                  // Hero(
                  //   tag: perfumeData.image,
                  //   child: Image.asset(
                  //     perfumeData.image,
                  //     height: 260.h,
                  //     fit: BoxFit.cover,
                  //   ),
                  // ),
                  CarouselButtons(
                    onTap: () {
                      _controller.nextPage();
                    },
                    color: AppColors.kPrimaryColor,
                    icon: const Icon(
                      Icons.arrow_forward_ios,
                      color: AppColors.kWhiteColor,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    currentPerfume.title,
                    style: AppTypography.kExtraBold20,
                  ),
                  Text(
                    "\$${currentPerfume.price}",
                    style: AppTypography.kExtraBold18,
                  )
                ],
              ),
              SizedBox(height: 6.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    currentPerfume.subTitle,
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
              SizedBox(
                height: 80.h,
                child: Text(
                  currentPerfume.description,
                  style: AppTypography.kMedium10
                      .copyWith(color: AppColors.kBlackColor),
                ),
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
                  DetailsWidget(
                    details: [
                      currentPerfume.size,
                      "Long lasting",
                      "Alcohol free 100%",
                    ],
                  )
                ],
              ),
            ],
          ),
        ),
        bottomSheet: Bounce(
          child: Container(
            height: 70.h,
            decoration: BoxDecoration(
              color: AppColors.kBlackColor,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(40.r),
                topRight: Radius.circular(40.r),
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
      ),
    );
  }
}
