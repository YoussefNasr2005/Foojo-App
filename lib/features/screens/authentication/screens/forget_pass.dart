import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:foojo_app/core/extensions.dart';
import 'package:foojo_app/core/styles/app_text_style.dart';
import 'package:foojo_app/core/widgets/app_buttons.dart';
import 'package:foojo_app/core/widgets/custom_textfield.dart';
import 'package:foojo_app/features/screens/authentication/widgets/mask.dart';
import 'package:foojo_app/routing/app_routes.dart';

class ForgetPass extends StatefulWidget {
  const ForgetPass({super.key});

  @override
  State<ForgetPass> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<ForgetPass> {
  late TextEditingController controllerEmail;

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
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
             const Mask(
                title: 'Forgot Password',
                description: 'Enter your email address to continue',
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
              borderRadius:const BorderRadius.only(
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
                    hintText: 'example@gmail.com',
                    controller: controllerEmail,
                    isPassword: false,
                    width: 400,
                  ),
                const  Spacer(),
                  AppButtons(
                    buttonText: 'Send Code',
                    onPressed: () {
                      if (_formkey.currentState!.validate()) {
                        GoRouter.of(context).pushNamed(
                          AppRoutes.verification,
                          extra: controllerEmail.text,
                        );
                      }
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
