import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:foojo_app/core/styles/app_colors.dart';
import 'package:foojo_app/core/styles/app_text_style.dart';

class CustomTextFormField extends StatefulWidget {
  final TextEditingController? controller;
  final int? maxLines;
  final Widget? suffixIcon, prefixIcon;
  final String? hintText;
  final String? Function(String?)? validator;
  final double? width, height, contentPadding, borderRadius, borderSideWidth;
  final Color? hintColor,
      borderSideColor,
      fillColor,
      textfieldColor,
      suffixIconColor;
  final bool isPassword, isName;
  final TextInputType? inputType;
  const CustomTextFormField({
    super.key,
    this.controller,
    this.suffixIcon,
    this.hintText,
    this.width,
    this.hintColor,
    this.contentPadding,
    this.borderRadius,
    this.borderSideColor,
    this.borderSideWidth,
    this.fillColor,
    this.height,
    this.textfieldColor,
    required this.isPassword,
    this.suffixIconColor,
    this.validator,
    required this.isName,
    this.prefixIcon,
    this.inputType,
    this.maxLines,
  });

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  bool isObscure = true;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SizedBox(
      width: widget.width ?? 327.w,
      child: TextFormField(
        maxLines: widget.maxLines ?? 1,
        keyboardType: widget.inputType ?? TextInputType.text,
        cursorColor: AppColors.primaryColor,
        validator:
            widget.validator ??
            (widget.isPassword == false
                ? (val) {
                    if (val == null || val.isEmpty) {
                      return !widget.isName
                          ? 'Enter your email'
                          : 'Enter your name';
                    }
                    if (!val.contains('@gmail.com')) {
                      return widget.isName ? null : 'Invalid Email';
                    }
                    return null;
                  }
                : (val) {
                    if (val == null || val.isEmpty) {
                      return 'Enter your password';
                    }
                    if (val.length < 8) {
                      return 'Invalid Password';
                    }
                    return null;
                  }),
        obscureText: widget.isPassword && isObscure,
        autofocus: false,
        controller: widget.controller,
        style:
            Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: widget.textfieldColor ?? colorScheme.onSurface,
              fontSize: 18,
            ) ??
            const TextStyle(fontSize: 18, fontWeight: FontWeight.normal),
        decoration: InputDecoration(
          hintText: widget.hintText,
          hintStyle: AppTextStyle.blackMedium24.copyWith(
            fontSize: 18,
            color: widget.hintColor ?? Colors.grey.shade600,
          ),
          suffixIcon: widget.isPassword
              ? IconButton(
                  onPressed: () {
                    setState(() {
                      isObscure = !isObscure;
                    });
                  },
                  icon: isObscure
                      ? const Icon(Icons.visibility_off)
                      : const Icon(Icons.visibility),
                )
              : widget.suffixIcon,
          prefixIcon: widget.prefixIcon,
          contentPadding: EdgeInsets.symmetric(
            horizontal: widget.contentPadding ?? 18.w,
            vertical: widget.contentPadding ?? 18.h,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(widget.borderRadius ?? 8.r),
            borderSide: BorderSide(
              color:
                  widget.borderSideColor ??
                  AppColors.primaryColor.withValues(alpha: 0.3),
              width: widget.borderSideWidth ?? 1,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(widget.borderRadius ?? 8.r),
            borderSide: BorderSide(
              color:
                  widget.borderSideColor ??
                  AppColors.primaryColor.withValues(alpha: 0.7),
              width: widget.borderSideWidth ?? 3,
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(widget.borderRadius ?? 8.r),
            borderSide: BorderSide(
              color: colorScheme.error,
              width: widget.borderSideWidth ?? 3,
            ),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(widget.borderRadius ?? 8.r),
            borderSide: BorderSide(
              color: colorScheme.error,
              width: widget.borderSideWidth ?? 3,
            ),
          ),
          filled: true,
          fillColor: widget.fillColor ?? colorScheme.surfaceContainerHighest,
        ),
      ),
    );
  }
}
