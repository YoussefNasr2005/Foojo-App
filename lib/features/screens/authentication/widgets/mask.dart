import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:foojo_app/features/screens/authentication/widgets/main_center_title.dart';
import 'package:foojo_app/features/screens/authentication/widgets/top_features.dart';

class Mask extends StatelessWidget {
  final String title, description;
  const Mask({super.key, required this.title, required this.description});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 170,
      child: Stack(
        children: [
          ...List.generate(
            10,
            (inex) => Positioned(
              left: 10,
              top: 10,
              child: SizedBox(
                height: 150,
                width: 150,
                child: SvgPicture.asset(
                  'assets/icons/mask.svg',
                  colorFilter:const ColorFilter.mode(
                    Colors.deepOrange,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
          ),
          ...List.generate(
            5,
            (inex) => Positioned(
              right: 10,
              child: SvgPicture.asset('assets/icons/mask2.svg'),
            ),
          ),
          Positioned(
            top: 60.h,
            left: 0,
            right: 0,
            child: MainCenterTitle(title: title, description: description),
          ),
          Positioned(
            child: Padding(
              padding:const EdgeInsets.only(top: 10, left: 10),
              child: Column(
                children: [
                  TopFeatures(
                    onPressed: () {
                      GoRouter.of(context).pop();
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
