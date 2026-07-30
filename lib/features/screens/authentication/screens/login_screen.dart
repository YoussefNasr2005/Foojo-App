import 'dart:math' hide log;
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:foojo_app/core/extensions.dart';
import 'package:foojo_app/core/styles/app_colors.dart';
import 'package:foojo_app/core/styles/app_text_style.dart';
import 'package:foojo_app/core/widgets/app_buttons.dart';
import 'package:foojo_app/core/widgets/custom_textfield.dart';
import 'package:foojo_app/features/data/SecureStorage/secure_storage.dart';
import 'package:foojo_app/features/data/app_services/app_sharedpreferences.dart';
import 'package:foojo_app/features/screens/authentication/widgets/or_login_with.dart';
import 'package:foojo_app/features/screens/authentication/widgets/social_links.dart';
import 'package:foojo_app/routing/app_routes.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late TextEditingController controllerEmail;
  late TextEditingController controllerPass;

  @override
  void initState() {
    super.initState();
    controllerEmail = TextEditingController();
    controllerPass = TextEditingController();
  }

  @override
  void dispose() {
    controllerEmail.dispose();
    controllerPass.dispose();
    super.dispose();
  }

  final _formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(children: [_buildTopSection(), _buildFormSection()]),
        ),
      ),
    );
  }

  Widget _buildTopSection() {
    return SizedBox(
      height: 230,
      child: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(painter: _RaysPainter(context.colors.primary)),
          ),
          Positioned(
            left: 20,
            right: 20,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: context.colors.surface,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(10),
                  topRight: Radius.circular(10),
                ),
              ),
              child: RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: 'Welcome to\n',
                      style: context.text.bodySmall!.copyWith(
                        fontSize: 22.sp,
                        color: context.colors.onSurface,
                      ),
                    ),
                    TextSpan(
                      text: 'Foojo ',
                      style: AppTextStyle.whiteSemiBold32.copyWith(
                        color: AppColors.primaryColor,
                        fontSize: 70.sp,
                      ),
                    ),
                    TextSpan(
                      text: 'App',
                      style: context.text.bodySmall!.copyWith(
                        color: context.colors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFormSection() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
      child: Form(
        key: _formkey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 40.h),
            Align(
              alignment: Alignment.topLeft,
              child: Text(
                'Email',
                style: AppTextStyle.blackMedium24.copyWith(
                  fontSize: 22.sp,
                  color: context.colors.primary,
                ),
              ),
            ),
            SizedBox(height: 8.h),
            CustomTextFormField(
              isName: false,
              controller: controllerEmail,
              isPassword: false,
              hintText: 'example@gmail.com',
              width: 400,
            ),
            SizedBox(height: 20.h),
            Align(
              alignment: Alignment.topLeft,
              child: Text(
                'Password',
                style: AppTextStyle.blackMedium24.copyWith(
                  fontSize: 22.sp,
                  color: context.colors.primary,
                ),
              ),
            ),
            SizedBox(height: 8.h),
            CustomTextFormField(
              isName: false,
              isPassword: true,
              width: 400,
              controller: controllerPass,
            ),
            SizedBox(height: 10.h),
            _buildRememberMeRow(),
            SizedBox(height: 15.h),
            AppButtons(
              buttonText: 'Login',
              onPressed: () async {
                GoRouter.of(context).pushReplacementNamed(AppRoutes.homeScreen);
                if (_formkey.currentState!.validate()) {
                  final savedEmail = await SecureStorage.getEmail();
                  final savedPassword = await SecureStorage.getPassword();

                  if (!mounted) return;

                  if (savedEmail == controllerEmail.text.trim() &&
                      savedPassword == controllerPass.text.trim()) {
                    final isFirstTime = AppSharedPrefs.isFirstTime();

                    if (isFirstTime) {
                      if (!mounted) return;
                      GoRouter.of(
                        context,
                      ).pushReplacementNamed(AppRoutes.splashScreen);
                    } else {
                      GoRouter.of(
                        context,
                      ).pushReplacementNamed(AppRoutes.homeScreen);
                    }
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'No account found, please register first',
                        ),
                      ),
                    );
                  }
                } else {
                  log('Invalid');
                }
              },
              type: ButtonType.elevated,
            ),
            _buildLastThreeWidgets(),
          ],
        ),
      ),
    );
  }

  Widget _buildLastThreeWidgets() {
    return Column(
      children: [
        SizedBox(height: 30.h),
        const OrLoginWithWidet(),
        SizedBox(height: 20.h),
        SocialLinksWidget(
          onTapSocialOne: () {},
          onTapSocialTwo: () {},
          onTapSocialThree: () {},
          onTapSocialFour: () {},
        ),
        SizedBox(height: 20.h),
        _buildSignUpRow(),
      ],
    );
  }

  Widget _buildRememberMeRow() {
    return Align(
      alignment: Alignment.centerRight,
      child: GestureDetector(
        onTap: () {
          GoRouter.of(context).pushNamed(AppRoutes.forgetPass);
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.primaryColor,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text('Forgot Password', style: AppTextStyle.whiteRegular14),
        ),
      ),
    );
  }

  Widget _buildSignUpRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Don't have an account?",
          style: AppTextStyle.blackRegular14C12.copyWith(
            fontWeight: FontWeight.bold,
            color: AppColors.primaryColor,
          ),
        ),
        TextButton(
          onPressed: () {
            GoRouter.of(context).pushNamed(AppRoutes.registerScreen);
          },
          child: Text(
            'Sign up',
            style: AppTextStyle.blackRegular14C12.copyWith(
              fontWeight: FontWeight.bold,
              color: context.colors.shadow,
            ),
          ),
        ),
      ],
    );
  }
}

class _RaysPainter extends CustomPainter {
  final Color color;

  const _RaysPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final center = Offset(size.width / 2, size.height * 0.5);
    const rayCount = 25;
    const rayLength = 100.0;
    const halfAngle = 0.009;

    for (int i = 0; i < rayCount; i++) {
      final angle = (i / rayCount) * 2 * pi;
      final path = Path()
        ..moveTo(center.dx, center.dy)
        ..lineTo(
          center.dx + rayLength * cos(angle - halfAngle),
          center.dy + rayLength * sin(angle - halfAngle),
        )
        ..lineTo(
          center.dx + rayLength * cos(angle + halfAngle),
          center.dy + rayLength * sin(angle + halfAngle),
        )
        ..close();
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _RaysPainter old) => old.color != color;
}
