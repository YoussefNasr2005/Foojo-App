import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:foojo_app/routing/app_routes.dart';
import 'package:go_router/go_router.dart';
import 'package:foojo_app/core/extensions.dart';
import 'package:foojo_app/core/styles/app_colors.dart';
import 'package:foojo_app/core/styles/app_text_style.dart';
import 'package:foojo_app/core/widgets/app_buttons.dart';

class FoodDetailes extends StatefulWidget {
  const FoodDetailes({super.key});

  @override
  State<FoodDetailes> createState() => _FoodDetailesState();
}

class _FoodDetailesState extends State<FoodDetailes> {
  List foodSize = ['S', 'M', 'L'];
  int selectedIndex = 0;
  int itemConut = 1;
  final List<double> priceWithSize = [5.0, 10.0, 15.0];

  @override
  Widget build(BuildContext context) {
    final selectedFoodType =
        GoRouterState.of(context).extra as Map<String, dynamic>;

    final price = double.parse(selectedFoodType['price']!);
    double sizePrice = selectedIndex != -1 ? priceWithSize[selectedIndex] : 0.0;
    final totalPrice = (price + sizePrice) * itemConut;
    final ingredients = selectedFoodType['ingredients'];

    return Scaffold(
      backgroundColor: Colors.blueGrey.shade100,
      appBar: AppBar(
        backgroundColor: Colors.blueGrey.shade100,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => GoRouter.of(context).pop(),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                _card(selectedFoodType),
                SizedBox(height: 20.h),
                Align(
                  alignment: Alignment.topLeft,
                  child: Text(
                    selectedFoodType['title']!,
                    style: AppTextStyle.whiteSemiBold32.copyWith(
                      color: AppColors.primaryColor,
                    ),
                  ),
                ),
                SizedBox(height: 20.h),
                Align(
                  alignment: Alignment.topLeft,
                  child: Text(
                    'Ingredients',
                    style: TextStyle(
                      color: context.colors.shadow,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
               const SizedBox(height: 10),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: List.generate(ingredients.length, (index) {
                    return Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primaryColor,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        ingredients[index],
                        style: TextStyle(
                          fontSize: 12,
                          color: context.colors.shadow,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    );
                  }),
                ),

                SizedBox(height: 20.h),

                Align(
                  alignment: Alignment.topLeft,
                  child: Text(
                    'Size',
                    style: TextStyle(
                      color: context.colors.shadow,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

               const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(foodSize.length, (index) {
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedIndex = selectedIndex == index ? -1 : index;
                        });
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        height: 45,
                        width: 45,
                        decoration: BoxDecoration(
                          color: selectedIndex == index
                              ? AppColors.primaryColor
                              : Colors.grey.shade200,
                          borderRadius: BorderRadius.circular(25),
                          border: Border.all(
                            color: selectedIndex == index
                                ? Colors.transparent
                                : Colors.grey.shade400,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            foodSize[index],
                            style: TextStyle(
                              color: selectedIndex == index
                                  ? Colors.white
                                  : Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
                SizedBox(height: 20.h),

                _addToCard(totalPrice, selectedIndex, selectedFoodType),

                SizedBox(height: 20.h),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _card(Map<String, dynamic> selectedFoodType) {
    return Card(
      color: AppColors.primaryColor,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.sp)),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              selectedFoodType['picture']!,
              height: 160.h,
              width: 160.w,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: 6.w),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 4.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    selectedFoodType['title']!,
                    style: AppTextStyle.blackMedium24,
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    selectedFoodType['description']!,
                    style: AppTextStyle.whiteRegular14.copyWith(
                      fontSize: 12.sp,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _addToCard(double totalPrice, selectedIndex, selectedFoodType) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(25),
        boxShadow: const [
          BoxShadow(
            blurRadius: 20,
            color: Colors.black12,
            offset: Offset(0, -5),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Price', style: AppTextStyle.blackMedium24),
                  Text(
                    '\$$totalPrice',
                    style: AppTextStyle.blackMedium24.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryColor,
                    ),
                  ),
                ],
              ),
              Container(
                height: 40.h,
                decoration: BoxDecoration(
                  color: AppColors.primaryColor,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                      onPressed: () {
                        setState(() {
                          if (itemConut > 1) itemConut--;
                        });
                      },
                      icon: const Icon(Icons.remove, color: Colors.white),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      itemConut.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 10),
                    IconButton(
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                      onPressed: () {
                        setState(() {
                          itemConut++;
                        });
                      },
                      icon: const Icon(Icons.add, color: Colors.white),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 15.h),
          SizedBox(
            height: 45.h,
            child: AppButtons(
              buttonText: 'Place Order',
              onPressed: () {
                GoRouter.of(context).pushNamed(
                  AppRoutes.placeOrder,
                  extra: totalPrice.toStringAsFixed(2),
                );
              },
              type: ButtonType.elevated,
            ),
          ),
          SizedBox(height: 20.h),
          SizedBox(
            height: 45.h,
            child: AppButtons(
              buttonText: 'Cancel Request',
              onPressed: () {
                GoRouter.of(context).pushReplacementNamed(AppRoutes.homeScreen);
              },
              type: ButtonType.elevated,
            ),
          ),
        ],
      ),
    );
  }
}
