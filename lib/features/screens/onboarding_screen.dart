import 'dart:developer';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:foojo_app/core/app_assets/app_assets.dart';
import 'package:foojo_app/core/styles/app_colors.dart';
import 'package:foojo_app/core/styles/app_text_style.dart';
import 'package:foojo_app/features/data/app_services/app_sharedpreferences.dart';
import 'package:foojo_app/routing/app_routes.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      bool isFirstTime = AppSharedPrefs.isFirstTime();
      log(isFirstTime.toString());
      if (!isFirstTime) {
        GoRouter.of(context).pushReplacementNamed(AppRoutes.splashScreen);
      }
    });
  }

  List<String> titles = [
    "Discover New Meals Easily",
    "Save Your Favorite Meals",
    "Top Requested Meals Join Our Menu",
  ];

  List<String> descriptions = [
    "Explore a variety of delicious meals from different sources",
    "Save meals you like and keep them for later",
    "Meals that get the most interest will be added to our main menu in the future",
  ];

  double currentIndex = 0;
  CarouselSliderController carouselSliderController =
      CarouselSliderController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(AppAssets.onBoardingImage),
          Positioned(
            bottom: 40.w,
            left: 32.w,
            child: Container(
              height: 400.h,
              width: 311.w,
              decoration: BoxDecoration(
                color: AppColors.primaryColor.withValues(alpha: .9),
                borderRadius: BorderRadius.circular(48),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 19.h),
                child: Column(
                  children: [
                    CarouselSlider(
                      carouselController: carouselSliderController,
                      options: CarouselOptions(
                        onPageChanged: (index, reason) {
                          setState(() {
                            currentIndex = index.toDouble();
                          });
                        },
                        height: 300.h,
                        viewportFraction: 0.9,
                        enlargeCenterPage: true,
                      ),
                      items: List.generate(titles.length, (index) {
                        return Builder(
                          builder: (BuildContext context) {
                            return Column(
                              children: [
                                SizedBox(
                                  width: 252.w,
                                  child: Text(
                                    titles[index],
                                    style: AppTextStyle.whiteSemiBold32,
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                                SizedBox(height: 16.h),
                                Text(
                                  descriptions[index],
                                  style: AppTextStyle.blackRegular14C12
                                      .copyWith(color: AppColors.whiteColor),
                                  textAlign: TextAlign.center,
                                ),
                                SizedBox(height: 36.h),
                                DotsIndicator(
                                  onTap: (index) {
                                    carouselSliderController.animateToPage(
                                      index,
                                    );
                                    setState(() {});
                                  },
                                  dotsCount: titles.length,
                                  position: currentIndex,
                                  decorator: DotsDecorator(
                                    size: const Size(26, 6),
                                    activeSize: const Size(26, 6),
                                    activeColor: AppColors.whiteColor,
                                    color: Color(0xffC2C2C2),
                                    activeShape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(5.0),
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(5.0),
                                    ),
                                  ),
                                ),
                                // SizedBox(height: 4.h),
                              ],
                            );
                          },
                        );
                      }).toList(),
                    ),
                    Spacer(),
                    currentIndex == 2
                        ? GestureDetector(
                            onTap: () => GoRouter.of(
                              context,
                            ).pushReplacementNamed(AppRoutes.locationAccess),
                            child: Container(
                              height: 62.w,
                              width: 62.w,
                              decoration: BoxDecoration(
                                color: AppColors.whiteColor,
                                borderRadius: BorderRadius.circular(84.sp),
                              ),
                              child: Icon(
                                Icons.arrow_forward,
                                size: 30.sp,
                                color: AppColors.primaryColor,
                              ),
                            ),
                          )
                        : Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              TextButton(
                                onPressed: () {
                                  GoRouter.of(context).pushReplacementNamed(
                                    AppRoutes.locationAccess,
                                  );
                                },
                                child: Text(
                                  'Skip',
                                  style: AppTextStyle.whiteRegular14,
                                ),
                              ),
                              SizedBox(width: 98.w),
                              TextButton(
                                onPressed: () {
                                  if (currentIndex <= 1) {
                                    currentIndex++;
                                    carouselSliderController.animateToPage(
                                      currentIndex.toInt(),
                                    );
                                  }
                                },
                                child: Text(
                                  'Next',
                                  style: AppTextStyle.whiteRegular14,
                                ),
                              ),
                            ],
                          ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
