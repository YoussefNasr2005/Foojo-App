import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:foojo_app/core/extensions.dart';
import 'package:foojo_app/core/styles/app_colors.dart';
import 'package:foojo_app/core/styles/app_text_style.dart';
import 'package:foojo_app/core/widgets/app_buttons.dart';
import 'package:foojo_app/features/screens/authentication/widgets/mask.dart';
import 'package:foojo_app/routing/app_routes.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class Verification extends StatefulWidget {
  const Verification({super.key});

  @override
  State<Verification> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<Verification> {
  late TextEditingController controllerEmail;
  PinInputController? pinController;

  final _formkey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    controllerEmail = TextEditingController();
  }

  @override
  void dispose() {
    controllerEmail.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final email = GoRouterState.of(context).extra as String;
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const Mask(
                title: 'Verification',
                description: 'We have sent a code to your email',
              ),
              Text(
                email,
                style: AppTextStyle.blackRegular14C12.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              _buildFormSection(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFormSection() {
    return Form(
      key: _formkey,
      child: Column(
        children: [
          SizedBox(height: 30.h),
          Container(
            height: 600.h,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.grey.shade800,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(50),
                topRight: Radius.circular(50),
              ),
            ),
            child: Padding(
              padding: EdgeInsets.all(24.sp),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text(
                        'Didn’t receive the code?',
                        style: AppTextStyle.whiteRegular14,
                      ),
                      const Spacer(),
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          'Resend',
                          style: AppTextStyle.whiteRegular14.copyWith(
                            decoration: TextDecoration.underline,
                            decorationColor: AppColors.whiteColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 30.h),
                  Align(
                    child: MaterialPinField(
                      keyboardType: TextInputType.number,
                      pinController: pinController,
                      textInputAction: TextInputAction.go,
                      length: 4,
                      onCompleted: (pin) {
                        log('PIN: $pin');
                        GoRouter.of(
                          context,
                        ).pushReplacementNamed(AppRoutes.loginScreen);
                      },
                      onChanged: (value) => log('Changed: $value'),
                      theme: MaterialPinTheme(
                        textStyle: AppTextStyle.whiteSemiBold32.copyWith(
                          fontSize: 22.sp,
                          color: context.colors.shadow,
                        ),
                        focusedFillColor: Colors.orange.shade100,
                        shape: MaterialPinShape.outlined,
                        cellSize: Size(70.w, 60.h),
                        borderRadius: BorderRadius.circular(8),
                        fillColor: const Color(0xffF0F5FA),
                        errorColor: Colors.red,
                      ),
                    ),
                  ),

                 const Spacer(),
                  AppButtons(
                    buttonText: 'Verify',
                    onPressed: () {
                      GoRouter.of(
                        context,
                      ).pushReplacementNamed(AppRoutes.loginScreen);
                    },
                    type: ButtonType.elevated,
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
