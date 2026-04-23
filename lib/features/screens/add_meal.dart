import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:foojo_app/core/styles/app_colors.dart';
import 'package:foojo_app/core/styles/app_text_style.dart';
import 'package:foojo_app/core/widgets/app_buttons.dart';
import 'package:foojo_app/core/widgets/custom_textfield.dart';
import 'package:foojo_app/features/data/dpHelper_sqflite/dbhelper.dart';
import 'package:foojo_app/features/data/models/meal_model.dart';
import 'package:foojo_app/routing/app_routes.dart';
import 'package:go_router/go_router.dart';

class AddMeal extends StatefulWidget {
  const AddMeal({super.key});

  @override
  State<AddMeal> createState() => _AddMealState();
}

class _AddMealState extends State<AddMeal> {
  final _key = GlobalKey<FormState>();
  late final TextEditingController mealNameController;
  late final TextEditingController imageUrlController;
  late final TextEditingController rateController;
  late final TextEditingController descriptionController;

  @override
  void initState() {
    super.initState();
    mealNameController = TextEditingController();
    imageUrlController = TextEditingController();
    rateController = TextEditingController();
    descriptionController = TextEditingController();
  }

  Dbhelper dbhelper = Dbhelper.instance;
  bool isLoading = false;
  @override
  void dispose() {
    mealNameController.dispose();
    imageUrlController.dispose();
    rateController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Add Meal',
          style: AppTextStyle.blackRegular14C12.copyWith(fontSize: 16.sp),
        ),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Form(
                key: _key,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 20.h),
                    Text('Meal Name'),
                    SizedBox(height: 8.h),
                    CustomTextFormField(
                      controller: mealNameController,
                      validator: (val) {
                        if (val == null || val.trim().isEmpty) {
                          return 'add meal name';
                        } else if (val.trim().length < 3) {
                          return 'Meal name must be at least 3 characters long';
                        }
                        return null;
                      },
                      isPassword: false,
                      isName: false,
                      hintText: 'Breakfast',
                    ),
                    SizedBox(height: 16.h),
                    Text('Image URL'),
                    SizedBox(height: 8.h),
                    CustomTextFormField(
                      validator: (val) {
                        if (val == null || val.trim().isEmpty) {
                          return "Image URL is required";
                        }
                        final uri = Uri.tryParse(val.trim());
                        if (uri == null || !uri.isAbsolute) {
                          return "Please enter a valid URL";
                        }
                        return null;
                      },
                      controller: imageUrlController,
                      isPassword: false,
                      isName: false,
                      hintText: 'https://food.com-meal',
                    ),
                    SizedBox(height: 16.h),
                    Text('Rate'),
                    SizedBox(height: 8.h),
                    CustomTextFormField(
                      inputType: TextInputType.number,
                      controller: rateController,
                      validator: (val) {
                        if (val == null || val.trim().isEmpty) {
                          return "please enter the rating";
                        }
                        final rate = double.tryParse(val.trim());
                        if (rate == null) {
                          return "Rating must be a number";
                        }
                        if (rate < 0 || rate > 5) {
                          return 'Rating must be between 0 -> 5';
                        }
                        return null;
                      },
                      isPassword: false,
                      isName: false,
                      hintText: '3.5 -> (5)',
                    ),
                    SizedBox(height: 8.h),
                    Text('Description'),
                    SizedBox(height: 8.h),
                    CustomTextFormField(
                      maxLines: 2,
                      controller: descriptionController,
                      validator: (val) {
                        if (val == null || val.isEmpty) {
                          return "Description is required";
                        }
                        if (val.length < 5) {
                          return "Description is too short";
                        }
                        return null;
                      },
                      isPassword: false,
                      isName: false,
                      hintText: 'meal description',
                    ),
                    SizedBox(height: 100.h),
                    AppButtons(
                      buttonText: 'Save',
                      onPressed: () async {
                        if (_key.currentState!.validate()) {
                          setState(() => isLoading = true);
                          try {
                            final meal = MealModel(
                              mealName: mealNameController.text.trim(),
                              mealUrl: imageUrlController.text.trim(),
                              mealRate: double.parse(
                                rateController.text.trim(),
                              ),
                              mealDescrip: descriptionController.text.trim(),
                            );

                            await dbhelper.insertMeal(meal);

                            if (mounted) {
                              GoRouter.of(
                                context,
                              ).pushReplacement(AppRoutes.mealsHome);
                            }
                          } catch (e) {
                            if (mounted) {
                              setState(() => isLoading = false);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('Error: $e')),
                              );
                            }
                          }
                        }
                      },
                      type: ButtonType.elevated,
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (isLoading)
            Container(
              child: Center(
                child: CircularProgressIndicator(color: AppColors.primaryColor),
              ),
            ),
        ],
      ),
    );
  }
}
