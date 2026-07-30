import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:foojo_app/core/extensions.dart';
import 'package:foojo_app/core/styles/app_colors.dart';
import 'package:foojo_app/core/styles/app_text_style.dart';

class OrLoginWithWidet extends StatelessWidget {
  const OrLoginWithWidet({super.key});

  @override
  Widget build(BuildContext context) {

    return Row(
      children: [
        SizedBox(
          width: 100.w,
          child:const Divider(color: AppColors.primaryColor, thickness: 2),
        ),
        SizedBox(width: 12.w),
        Text(
          'Or Login with',
          style: AppTextStyle.blackRegular14C12.copyWith(
            color: context.colors.shadow
          ),
        ),
        SizedBox(width: 12.w),
        SizedBox(
          width: 100.w,
          child:const Divider(color: AppColors.primaryColor, thickness: 2),
        ),
      ],
    );
  }
}
