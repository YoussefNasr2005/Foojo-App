import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:foojo_app/core/extensions.dart';

class SocialLinksWidget extends StatelessWidget {
  final VoidCallback? onTapSocialOne;
  final VoidCallback? onTapSocialTwo;
  final VoidCallback? onTapSocialThree;
  final VoidCallback? onTapSocialFour;
  const SocialLinksWidget({
    super.key,
    required this.onTapSocialOne,
    required this.onTapSocialTwo,
    required this.onTapSocialThree,
    required this.onTapSocialFour,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      mainAxisSize: MainAxisSize.max,
      children: [
        GestureDetector(
          onTap: onTapSocialOne,
          child: SizedBox(
            height: 40,
            child: SvgPicture.asset('assets/icons/facebook.svg'),
          ),
        ),

        GestureDetector(
          onTap: onTapSocialTwo,
          child: SizedBox(
            height: 30,
            child: SvgPicture.asset(
              'assets/icons/x.svg',
              colorFilter: ColorFilter.mode(
                context.colors.shadow,
                BlendMode.srcIn,
              ),
            ),
          ),
        ),

        GestureDetector(
          onTap: onTapSocialThree,
          child: SizedBox(
            height: 40,
            child: SvgPicture.asset('assets/icons/whatsapp.svg'),
          ),
        ),

        GestureDetector(
          onTap: onTapSocialFour,
          child: SizedBox(
            height: 40,
            child: SvgPicture.asset(
              'assets/icons/apple.svg',
              colorFilter: ColorFilter.mode(
                context.colors.shadow,
                BlendMode.srcIn,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
