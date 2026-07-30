import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:foojo_app/core/styles/app_colors.dart';
import 'package:foojo_app/routing/app_routes.dart';

class LocationAccess2 extends StatelessWidget {
  const LocationAccess2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('assets/images/location2.png'),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  GoRouter.of(context).pushReplacementNamed(
                    AppRoutes.locationAccess2,
                  ); //active location request
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.secondaryColor,
                  fixedSize: Size(327.w, 52.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(16),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.location_searching_rounded, size: 25.sp),
                    SizedBox(width: 4.w),
                    const Text('Access Now'),
                  ],
                ),
              ),
              SizedBox(height: 35.h),
              ElevatedButton(
                onPressed: () {
                  GoRouter.of(
                    context,
                  ).pushReplacementNamed(AppRoutes.homeScreen);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.secondaryColor,
                  fixedSize: Size(327.w, 52.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(16),
                  ),
                ),
                child:const Text('Not Now, continue to app'),
              ),

              SizedBox(height: 35.h),
            ],
          ),
        ),
      ),
    );
  }
}
