import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:foojo_app/core/styles/app_colors.dart';

class AppTextStyle {
  static TextStyle get whiteSemiBold32 => GoogleFonts.inter(
        color: AppColors.whiteColor,
        fontSize: 32.sp,
        fontWeight: FontWeight.w600,
      );

  static TextStyle get whiteRegular14 => GoogleFonts.inter(
        color: AppColors.whiteColor,
        fontSize: 14.sp,
        fontWeight: FontWeight.w600,
      );

  static TextStyle get blackMedium24 => GoogleFonts.inter(
        color: AppColors.secondaryColor,
        fontSize: 24.sp,
        fontWeight: FontWeight.w500,
      );

  static TextStyle get blackRegular14C12 => GoogleFonts.inter(
        color: AppColors.secondaryColor,
        fontSize: 14.sp,
        fontWeight: FontWeight.w400,
      );
}
