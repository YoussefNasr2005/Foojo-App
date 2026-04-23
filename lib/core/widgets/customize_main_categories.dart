import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:foojo_app/core/extensions.dart';
import 'package:foojo_app/core/styles/app_text_style.dart';
import 'package:foojo_app/core/widgets/card_details.dart';

class CustomizeMainCategories extends StatefulWidget {
  const CustomizeMainCategories({
    super.key,
    required this.imageAsset,
    required this.categoryName,
    required this.itemTypes,
    // required this.itemDetails, فيما بعد لما تخصص داتا لكل كاتيجوري
  });
  final String imageAsset, categoryName, itemTypes;

  @override
  State<CustomizeMainCategories> createState() =>
      _CustomizeMainCategoriesState();
}

class _CustomizeMainCategoriesState extends State<CustomizeMainCategories> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 327.w,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(widget.imageAsset),
            SizedBox(height: 8.h),
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: '${widget.categoryName}\n',
                    style: AppTextStyle.blackMedium24.copyWith(
                      color: context.colors.shadow,
                    ),
                  ),
                  TextSpan(
                    text: ' ${widget.itemTypes}\n',
                    style: AppTextStyle.blackRegular14C12.copyWith(
                      color: Color(0xff0004F9),
                    ),
                  ),
                ],
              ),
            ),
            CardDetails(),
          ],
        ),
      ),
    );
  }
}
