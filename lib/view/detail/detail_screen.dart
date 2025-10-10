import 'package:animate_do/animate_do.dart' hide Bounce;
import 'package:bounce/bounce.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:like_button/like_button.dart';
import 'package:modern_perfume_app/models/perfume_model.dart';
import 'package:modern_perfume_app/resources/app_colors.dart';
import 'package:modern_perfume_app/resources/app_typography.dart';
import 'package:modern_perfume_app/view/detail/widgets/carousel_buttons.dart';
import 'package:modern_perfume_app/view/detail/widgets/details_widget.dart';
import 'package:modern_perfume_app/view/detail/widgets/quantity_widget.dart';
import 'package:modern_perfume_app/widgets/background_widget.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  final CarouselSliderController _controller = CarouselSliderController();
  late List<PerfumeModel> perfumeList;
  late int _currentIndex;
  late List<bool> isLikedList;
  bool animate = true;
  late AnimationController controller;

  @override
  void initState() {
    super.initState();
    final args = Get.arguments;
    perfumeList = args['list'];
    _currentIndex = args['initialIndex'];
    isLikedList = List.generate(perfumeList.length, (_) => false);
  }

  var perfumeData = Get.arguments;

  @override
  Widget build(BuildContext context) {
    final currentPerfume = perfumeList[_currentIndex];
    return BackgroundWidget(
      child: Scaffold(
        appBar: AppBar(
          leading: FadeInDown(
            duration: const Duration(milliseconds: 600),
            child: IconButton(
              onPressed: () async {
                setState(() {
                  animate = !animate;
                });
                await Future.delayed(const Duration(milliseconds: 800));
                Get.back();
              },
              icon: const Icon(Icons.arrow_back_ios_new),
            ),
          ),
          actions: [
            FadeInRight(
              duration: const Duration(milliseconds: 600),
              animate: animate,
              controller: (controller) => controller = controller,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: LikeButton(
                    isLiked: isLikedList[_currentIndex],
                    onTap: (isLiked) async {
                      setState(() {
                        isLikedList[_currentIndex] = !isLiked;
                        debugPrint("The likedList $isLikedList");
                      });
                      return !isLiked;
                    },
                    padding: EdgeInsets.zero,
                    size: 24,
                    circleColor: const CircleColor(
                      start: AppColors.kBlackColor,
                      end: AppColors.kBlackColor,
                    ),
                    bubblesColor: const BubblesColor(
                      dotPrimaryColor: AppColors.kRedColor,
                      dotSecondaryColor: AppColors.kRedColor,
                    ),
                    likeBuilder: (bool isLiked) {
                      return Icon(
                        isLiked ? Icons.favorite : Icons.favorite_outline,
                        color: isLiked
                            ? AppColors.kRedColor
                            : AppColors.kBlackColor,
                        size: 24,
                      );
                    }),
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
                  FadeInUp(
                    duration: const Duration(milliseconds: 700),
                    animate: animate,
                    controller: (controller) => controller = controller,
                    child: CarouselButtons(
                      onTap: () {
                        _controller.previousPage();
                      },
                      color: AppColors.kBlackColor,
                      icon: const Icon(
                        Icons.arrow_back_ios_new,
                        color: AppColors.kWhiteColor,
                      ),
                    ),
                  ),
                  Expanded(
                    child: FadeInUp(
                      duration: const Duration(milliseconds: 900),
                      animate: animate,
                      controller: (controller) => controller = controller,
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
                            },
                          ),
                        ),
                      ),
                    ),
                  ),
                  FadeInUp(
                    duration: const Duration(milliseconds: 1100),
                    animate: animate,
                    controller: (controller) => controller = controller,
                    child: CarouselButtons(
                      onTap: () {
                        _controller.nextPage();
                      },
                      color: AppColors.kPrimaryColor,
                      icon: const Icon(
                        Icons.arrow_forward_ios,
                        color: AppColors.kWhiteColor,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30.h),
              FadeInUp(
                duration: const Duration(milliseconds: 800),
                animate: animate,
                controller: (controller) => controller = controller,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      currentPerfume.title,
                      style: AppTypography.kExtraBold20,
                    ),
                    Text(
                      "\$${currentPerfume.price}",
                      style: AppTypography.kExtraBold18,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 6.h),
              FadeInUp(
                duration: const Duration(milliseconds: 900),
                animate: animate,
                controller: (controller) => controller = controller,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      currentPerfume.subTitle,
                      style: AppTypography.kBold12.copyWith(
                        color: AppColors.kGreyColor,
                        letterSpacing: 0,
                      ),
                    ),
                    Text(
                      "PRICE",
                      style: AppTypography.kExtraBold12.copyWith(
                        color: AppColors.kPrimaryColor,
                        letterSpacing: 0,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20.h),
              FadeInUp(
                duration: const Duration(milliseconds: 1000),
                animate: animate,
                controller: (controller) => controller = controller,
                child: SizedBox(
                  height: 80.h,
                  child: Text(
                    currentPerfume.description,
                    style: AppTypography.kMedium10
                        .copyWith(color: AppColors.kBlackColor),
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              FadeInUp(
                duration: const Duration(milliseconds: 1100),
                animate: animate,
                controller: (controller) => controller = controller,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    QuantityCounter(),
                    DetailsWidget(
                      details: [
                        currentPerfume.size,
                        "Long lasting",
                        "Alcohol free 100%",
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        bottomSheet: FadeInUp(
          duration: const Duration(milliseconds: 1200),
          child: Bounce(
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
                    style: AppTypography.kBold14.copyWith(
                      color: AppColors.kWhiteColor,
                      letterSpacing: 0,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
