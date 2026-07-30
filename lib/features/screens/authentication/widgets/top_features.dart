import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:foojo_app/core/styles/app_text_style.dart';
import 'package:foojo_app/features/screens/authentication/widgets/custom_icon_button.dart';

class TopFeatures extends StatelessWidget {
  final IconData? rightIcon, leftIcon;
  final Color? colorRightIcon, colorLeftIcon;
  final String? centerText;
  final bool? isThereText;
  final bool? isThereLastIcon;
  final void Function()? onPressed;
  const TopFeatures({
    super.key,
    this.rightIcon,
    this.leftIcon,
    this.centerText,
    this.colorRightIcon,
    this.colorLeftIcon,
    this.isThereText,
    this.isThereLastIcon,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomIconButton(
          type: BorderType.circle,
          icon: leftIcon ?? Icons.arrow_back_ios_new,
          color: colorScheme.onSurface,
          onPressed:
              onPressed ??
              () {
                GoRouter.of(context).pop();
              },
        ),
        isThereText == true
            ? Text(
                centerText ?? 'My Profile',
                style: AppTextStyle.blackRegular14C12.copyWith(
                  fontSize: 18.sp,
                  color: colorScheme.onSurface,
                ),
              )
            : const SizedBox.shrink(),
        isThereLastIcon == true
            ? CustomIconButton(
                type: BorderType.circle,
                icon: rightIcon ?? Icons.note_alt_outlined,
                color: colorScheme.onSurface,
                onPressed: () {},
              )
            : const SizedBox.shrink(),
      ],
    );
  }
}
