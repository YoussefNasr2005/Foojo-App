import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:foojo_app/core/extensions.dart';
import 'package:foojo_app/core/styles/app_colors.dart';
import 'package:foojo_app/core/styles/app_text_style.dart';

class CardDetails extends StatelessWidget {
  const CardDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.star, color: AppColors.primaryColor),
        Text(
          '4.7',
          style: AppTextStyle.blackRegular14C12.copyWith(
            fontWeight: FontWeight.bold,
            color: context.colors.shadow,
          ),
        ),
        SizedBox(width: 24.w),
        const Icon(Icons.delivery_dining, color: AppColors.primaryColor),
        Text(
          'Free',
          style: AppTextStyle.blackRegular14C12.copyWith(
            color: context.colors.shadow,
          ),
        ),
        SizedBox(width: 24.w),
        const Icon(Icons.access_time, color: AppColors.primaryColor),
        Text(
          '20-30 min',
          style: AppTextStyle.blackRegular14C12.copyWith(
            color: context.colors.shadow,
          ),
        ),
      ],
    );
  }
}
