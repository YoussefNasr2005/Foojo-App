import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:foojo_app/core/extensions.dart';
import 'package:foojo_app/core/styles/app_colors.dart';
import 'package:foojo_app/core/styles/app_text_style.dart';
import 'package:foojo_app/core/widgets/food_item.dart';
import 'package:foojo_app/features/data/dpHelper_sqflite/dbhelper.dart';
import 'package:foojo_app/routing/app_routes.dart';
import 'package:go_router/go_router.dart';

class MealsHome extends StatefulWidget {
  const MealsHome({super.key});

  @override
  State<MealsHome> createState() => _MealsHomeState();
}

class _MealsHomeState extends State<MealsHome> {
  late Future mealsFuture;

  @override
  void initState() {
    super.initState();
    mealsFuture = dbhelper.getMeals();
  }

  Dbhelper dbhelper = Dbhelper.instance;
  final maxMeals = 4;
  int mealsCount = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        shape: const CircleBorder(
          side: BorderSide(color: AppColors.primaryColor, width: 3),
        ),
        onPressed: () async {
          final router = GoRouter.of(context);
          final messanger = ScaffoldMessenger.of(context);
          final meals = await dbhelper.getMeals();

          if (!mounted) return;

          if (meals.length < maxMeals) {
            router.pushNamed(AppRoutes.addMeal);
          } else {
            messanger.showSnackBar(
              SnackBar(
                content: Text(
                  'You’ve reached the maximum number of meals ($maxMeals).',
                ),
                duration: const Duration(seconds: 2),
              ),
            );
          }
        },
        backgroundColor: AppColors.whiteColor,
        child: Icon(Icons.add, size: 30.sp, color: AppColors.primaryColor),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                Transform.scale(
                  scale: 1.7,
                  child: Image.asset(
                    'assets/images/topPhoto.jpg',
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  top: 90,
                  left: 50,
                  child: Container(
                    height: 150.h,
                    width: 200.w,
                    decoration: BoxDecoration(
                      color: Colors.orange.withValues(alpha: 0.09),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.all(8),
                    child: Text(
                      'Welcome Add A New Recipe',
                      style: AppTextStyle.whiteSemiBold32.copyWith(),
                    ),
                  ),
                ),
                Positioned(
                  top: 40,
                  left: 10,
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.primaryColor,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    height: 50.h,
                    width: 50.w,
                    child: IconButton(
                      onPressed: () => GoRouter.of(
                        context,
                      ).pushReplacementNamed(AppRoutes.homeScreen),
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 70.h),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Column(
                children: [
                  FutureBuilder(
                    future: mealsFuture,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const CircularProgressIndicator(
                          color: AppColors.primaryColor,
                        );
                      }
                      if (snapshot.hasError) {
                        return Center(child: Text('Error: ${snapshot.error}'));
                      }
                      if (!snapshot.hasData || snapshot.data!.isEmpty) {
                        return Center(
                          child: Column(
                            children: [
                              SizedBox(height: 180.h),
                              Text(
                                'You haven’t added any meals yet.\nAdd up to 4 meals to get started.',
                                style: AppTextStyle.blackRegular14C12.copyWith(
                                  color: context.colors.shadow,
                                  fontSize: 16.sp,
                                ),
                              ),
                            ],
                          ),
                        );
                      }
                      final meals = snapshot.data!;
                      if (snapshot.hasData) {
                        return Column(
                          children: [
                            GridView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: meals.length,
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisSpacing: 20.w,
                                    crossAxisCount: 2,
                                    mainAxisSpacing: 22.w,
                                  ),
                              itemBuilder: (context, index) {
                                final meal = meals[index];
                                return FoodItemWidget(
                                  imageUrl: meal.mealUrl,
                                  name: meal.mealName,
                                  rate: meal.mealRate,
                                  onTap: () {},
                                );
                              },
                            ),
                          ],
                        );
                      }
                      return Container();
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
