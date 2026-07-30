import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:foojo_app/features/data/SecureStorage/secure_storage.dart';
import 'package:foojo_app/features/data/app_services/app_sharedpreferences.dart';
import 'package:foojo_app/features/screens/authentication/provider/theme_provider.dart';
import 'package:foojo_app/features/screens/authentication/provider/user_provider.dart';
import 'package:go_router/go_router.dart';
import 'package:foojo_app/core/extensions.dart';
import 'package:foojo_app/core/styles/app_colors.dart';
import 'package:foojo_app/core/styles/app_text_style.dart';
import 'package:foojo_app/core/widgets/customize_main_categories.dart';
import 'package:foojo_app/routing/app_routes.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Map<String, String>> pictureList = [
    {'title': 'Pasta', 'picture': 'assets/images/pasta.png'},
    {'title': 'Breakfast', 'picture': 'assets/images/egg.png'},
    {'title': 'Fries', 'picture': 'assets/images/potato.png'},
  ];
  bool isPizza = false;

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  void _loadUser() async {
    await AppSharedPrefs.setFirstTimeFalse();
    final userInfo = await SecureStorage.getUserModel();

    if (!mounted || userInfo == null) return;

    context.read<UserProvider>().updateUserData(
      userName: userInfo.name,
      userEmail: userInfo.email,
      userPassWord: userInfo.pass,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 8.h),
                _buildTopSection(),
                SizedBox(height: 7.h),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'Hey ${context.watch<UserProvider>().userName} ',
                        style: AppTextStyle.blackRegular14C12.copyWith(
                          fontSize: 16.sp,
                          color: context.colors.shadow,
                        ),
                      ),
                      TextSpan(
                        text: 'Good Afternoon!',
                        style: AppTextStyle.blackRegular14C12.copyWith(
                          fontSize: 16.sp,
                          color: context.colors.shadow,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 18.h),
                Text(
                  'Your Opinion Is The Future!',
                  style: AppTextStyle.blackMedium24.copyWith(
                    fontSize: 20.sp,
                    color: context.colors.shadow,
                  ),
                ),
                SizedBox(height: 18.h),
                _firstCategory(),
                SizedBox(height: 8.h),
                Row(
                  children: [
                    Text(
                      'Browse Menus',
                      style: AppTextStyle.blackMedium24.copyWith(
                        fontSize: 20.sp,
                        color: context.colors.shadow,
                      ),
                    ),
                  const  Spacer(),
                    TextButton(
                      onPressed: () => GoRouter.of(
                        context,
                      ).pushNamed(AppRoutes.searchFood, extra: true),
                      child: Text(
                        'See All',
                        style: AppTextStyle.whiteRegular14.copyWith(
                          color: AppColors.primaryColor,
                          decoration: TextDecoration.underline,
                          decorationColor: context.colors.shadow,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 15.h),
                _secondCategory(),
                SizedBox(height: 20.h),
                Align(
                  alignment: Alignment.topRight,
                  child: TextButton(
                    onPressed: () => GoRouter.of(
                      context,
                    ).pushNamed(AppRoutes.searchFood, extra: false),
                    child: Text(
                      'See All',
                      style: AppTextStyle.whiteRegular14.copyWith(
                        color: AppColors.primaryColor,
                        decoration: TextDecoration.underline,
                        decorationColor: context.colors.shadow,
                      ),
                    ),
                  ),
                ),
                _thirdCategory(),
                SizedBox(height: 20.h),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTopSection() {
    final provider = context.watch<ThemeProvider>();
    return Row(
      children: [
        Container(
          height: 45.w,
          width: 45.w,
          decoration: BoxDecoration(
            color:const Color(0xffECF0F4),
            borderRadius: BorderRadius.circular(45),
          ),
          child:const Icon(Icons.sort, color: Colors.black),
        ),
        SizedBox(width: 18.w),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Menu Selection',
              style: AppTextStyle.blackRegular14C12.copyWith(
                color: AppColors.primaryColor,
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              'Choose what users prefer',
              style: AppTextStyle.blackRegular14C12.copyWith(
                fontSize: 12.sp,
                color: context.colors.shadow,
              ),
            ),
          ],
        ),
       const Spacer(),
        Container(
          height: 45.w,
          width: 45.w,
          decoration: BoxDecoration(
            color: AppColors.primaryColor,
            borderRadius: BorderRadius.circular(45),
          ),

          child: IconButton(
            onPressed: () async {
              context.read<ThemeProvider>().toggleTheme();
            },
            icon: Icon(
              provider.themeMode == ThemeMode.dark
                  ? Icons.light_mode
                  : Icons.dark_mode,
            ),

            color: AppColors.whiteColor,
          ),
        ),
      ],
    );
  }

  Widget _firstCategory() {
    return Row(
      children: [
        Container(
          height: 45.w,
          width: 45.w,
          decoration: BoxDecoration(
            color: const Color(0xffECF0F4),
            borderRadius: BorderRadius.circular(45),
          ),
          child: IconButton(
            onPressed: () =>
                GoRouter.of(context).pushReplacementNamed(AppRoutes.mealsHome),
            icon:const Icon(Icons.add_circle_outline),
            color: Colors.black,
          ),
        ),
        SizedBox(width: 18.w),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Suggest Meals',
              style: AppTextStyle.blackRegular14C12.copyWith(
                color: AppColors.primaryColor,
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              'Add meals for future menu selection',
              style: AppTextStyle.blackRegular14C12.copyWith(
                fontSize: 12.sp,
                color: context.colors.shadow,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _secondCategory() {
    return GestureDetector(
      onTap: () =>
          GoRouter.of(context).pushNamed(AppRoutes.searchFood, extra: true),
      child:const CustomizeMainCategories(
        imageAsset: 'assets/images/mainPizza.png',
        categoryName: 'Pizza House',
        itemTypes: 'Pepperoni - Mushroom - Hawaiian - Wingsn',
      ),
    );
  }

  Widget _thirdCategory() {
    return GestureDetector(
      onTap: () =>
          GoRouter.of(context).pushNamed(AppRoutes.searchFood, extra: false),
      child:const CustomizeMainCategories(
        imageAsset: 'assets/images/burger.png',
        categoryName: 'Burger Hub',
        itemTypes: 'Beef - Chicken - Cheese - BBQ - Crispy',
      ),
    );
  }
}
