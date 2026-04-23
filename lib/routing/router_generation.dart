import 'package:foojo_app/features/data/app_services/auth_service.dart';
import 'package:foojo_app/features/screens/place_order.dart';
import 'package:go_router/go_router.dart';
import 'package:foojo_app/features/screens/add_meal.dart';
import 'package:foojo_app/features/screens/fisrt_category_details.dart';
import 'package:foojo_app/features/screens/food_detailes.dart';
import 'package:foojo_app/features/screens/home_screen.dart';
import 'package:foojo_app/features/screens/authentication/screens/forget_pass.dart';
import 'package:foojo_app/features/screens/authentication/screens/location_access.dart';
import 'package:foojo_app/features/screens/authentication/screens/location_access2.dart';
import 'package:foojo_app/features/screens/authentication/screens/login_screen.dart';
import 'package:foojo_app/features/screens/authentication/screens/register_screen.dart';
import 'package:foojo_app/features/screens/authentication/screens/verification.dart';
import 'package:foojo_app/features/screens/meals_home.dart';
import 'package:foojo_app/features/screens/onboarding_screen.dart';
import 'package:foojo_app/features/screens/search_food.dart';
import 'package:foojo_app/features/screens/splash_screen.dart';
import 'package:foojo_app/routing/app_routes.dart';

class RouterGeneration {
  static GoRouter goRouter = GoRouter(
    redirect: (context, state) {
      final isLoggedIn = AuthService.isLoggedIn;
      final goingToLogin = state.matchedLocation == AppRoutes.loginScreen;
      if (isLoggedIn && goingToLogin) {
        return AppRoutes.homeScreen;
      }

      return null;
    },
    initialLocation: AppRoutes.loginScreen,
    routes: [
      GoRoute(
        path: AppRoutes.onBoardingScreen,
        name: AppRoutes.onBoardingScreen,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: AppRoutes.homeScreen,
        name: AppRoutes.homeScreen,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: AppRoutes.addMeal,
        name: AppRoutes.addMeal,
        builder: (context, state) => const AddMeal(),
      ),
      GoRoute(
        path: AppRoutes.loginScreen,
        name: AppRoutes.loginScreen,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.registerScreen,
        name: AppRoutes.registerScreen,
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: AppRoutes.forgetPass,
        name: AppRoutes.forgetPass,
        builder: (context, state) => const ForgetPass(),
      ),
      GoRoute(
        path: AppRoutes.verification,
        name: AppRoutes.verification,
        builder: (context, state) => const Verification(),
      ),
      GoRoute(
        path: AppRoutes.locationAccess,
        name: AppRoutes.locationAccess,
        builder: (context, state) => const LocationAccess(),
      ),
      GoRoute(
        path: AppRoutes.locationAccess2,
        name: AppRoutes.locationAccess2,
        builder: (context, state) => const LocationAccess2(),
      ),

      GoRoute(
        path: AppRoutes.searchFood,
        name: AppRoutes.searchFood,
        builder: (context, state) => const SearchFood(),
      ),
      GoRoute(
        path: AppRoutes.foodDetailes,
        name: AppRoutes.foodDetailes,

        builder: (context, state) => const FoodDetailes(),
      ),
      GoRoute(
        path: AppRoutes.firstCategoryDetails,
        name: AppRoutes.firstCategoryDetails,
        builder: (context, state) => const FirstCategoryDetails(),
      ),
      GoRoute(
        path: AppRoutes.splashScreen,
        name: AppRoutes.splashScreen,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.mealsHome,
        name: AppRoutes.mealsHome,
        builder: (context, state) => const MealsHome(),
      ),
      GoRoute(
        path: AppRoutes.placeOrder,
        name: AppRoutes.placeOrder,
        builder: (context, state) => PlaceOrder(),
      ),
    ],
  );
}
