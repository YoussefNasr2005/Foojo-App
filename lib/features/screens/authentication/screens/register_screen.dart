import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:foojo_app/features/screens/authentication/provider/user_provider.dart';
import 'package:go_router/go_router.dart';
import 'package:foojo_app/core/extensions.dart';
import 'package:foojo_app/core/styles/app_text_style.dart';
import 'package:foojo_app/core/widgets/app_buttons.dart';
import 'package:foojo_app/core/widgets/custom_textfield.dart';
import 'package:foojo_app/features/data/SecureStorage/secure_storage.dart';
import 'package:foojo_app/features/screens/authentication/widgets/mask.dart';
import 'package:foojo_app/routing/app_routes.dart';
import 'package:provider/provider.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<RegisterScreen> {
  late TextEditingController controllerName;
  late TextEditingController controllerEmail;
  late TextEditingController controllerPass;
  late TextEditingController controllerPass2;
  final _formkey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    controllerName = TextEditingController();
    controllerEmail = TextEditingController();
    controllerPass = TextEditingController();
    controllerPass2 = TextEditingController();
  }

  @override
  void dispose() {
    controllerName.dispose();
    controllerEmail.dispose();
    controllerPass.dispose();
    controllerPass2.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const Mask(title: 'Sign Up', description: 'Sign up to get started'),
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
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 30.h),
            SingleChildScrollView(
              child: Container(
                height: 650.h,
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
                      Align(
                        alignment: Alignment.topLeft,
                        child: Text(
                          'First Name',
                          style: AppTextStyle.blackMedium24.copyWith(
                            fontSize: 18.sp,
                            color: context.colors.primary,
                          ),
                        ),
                      ),
                      SizedBox(height: 8.h),
                      CustomTextFormField(
                        isName: true,
                        hintText: 'Mr: Jo',
                        controller: controllerName,
                        isPassword: false,
                        width: 400,
                      ),
                      SizedBox(height: 8.h),
                      Align(
                        alignment: Alignment.topLeft,
                        child: Text(
                          'Email',
                          style: AppTextStyle.blackMedium24.copyWith(
                            fontSize: 18.sp,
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
                      SizedBox(height: 8.h),
                      Align(
                        alignment: Alignment.topLeft,
                        child: Text(
                          'Password',
                          style: AppTextStyle.blackMedium24.copyWith(
                            fontSize: 18.sp,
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
                      SizedBox(height: 8.h),
                      Align(
                        alignment: Alignment.topLeft,
                        child: Text(
                          'Re-Type Password',
                          style: AppTextStyle.blackMedium24.copyWith(
                            fontSize: 18.sp,
                            color: context.colors.primary,
                          ),
                        ),
                      ),

                      SizedBox(height: 8.h),
                      CustomTextFormField(
                        isName: false,
                        isPassword: true,
                        width: 400,
                        controller: controllerPass2,
                        validator: (val) {
                          if (val == null || val.isEmpty) {
                            return 'Enter your password';
                          }
                          if (val.trim() != controllerPass.text) {
                            return 'Passwords do not match';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 30.h),

                      AppButtons(
                        buttonText: 'Sign Up',
                        onPressed: () async {
                          if (_formkey.currentState!.validate()) {
                            final savedEmail = await SecureStorage.getEmail();

                            if (!mounted) return;
                            if (savedEmail != null &&
                                savedEmail == controllerEmail.text.trim()) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('This email is already used!'),
                                ),
                              );
                              return;
                            }
                            await SecureStorage.saveUser(
                              name: controllerName.text.trim(),
                              password: controllerPass.text.trim(),
                              email: controllerEmail.text.trim(),
                            );
                            if (!mounted) return;

                            context.read<UserProvider>().updateUserData(
                              userName: controllerName.text.trim(),
                              userEmail: controllerEmail.text.trim(),
                              userPassWord: controllerPass.text.trim(),
                            );

                            if (!mounted) return;
                            log('تم التسجيل بنجاح');

                            await GoRouter.of(
                              context,
                            ).pushReplacementNamed(AppRoutes.splashScreen);
                          } else {
                            log('Invalid');
                          }
                        },
                        type: ButtonType.elevated,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
