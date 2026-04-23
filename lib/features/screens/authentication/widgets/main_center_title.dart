import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:foojo_app/core/extensions.dart';
import 'package:foojo_app/core/styles/app_colors.dart';
import 'package:foojo_app/core/styles/app_text_style.dart';

class MainCenterTitle extends StatelessWidget {
  final String title, description;
  const MainCenterTitle({
    super.key,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 23.h),
        Text(
          title,
          style: AppTextStyle.whiteSemiBold32.copyWith(
            color: AppColors.primaryColor,
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          description,
          style: AppTextStyle.blackRegular14C12.copyWith(
            color: context.colors.shadow,
          ),
        ),
      ],
    );
  }
}
