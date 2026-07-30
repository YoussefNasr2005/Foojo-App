import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:foojo_app/core/styles/app_colors.dart';
import 'package:foojo_app/core/styles/app_text_style.dart';

class AppThemes {
  static const _darkBackground = Color(0xFF0A0A0A);
  static const _darkSurface = Color(0xFF141414);
  static const _darkCard = Color(0xFF1C1C1C);
  static const _darkElevated = Color(0xFF242424);
  static const _darkBorder = Color(0xFF2A2A2A);
  static const _darkTextPrimary = Color(0xFFF5F5F5);
  static const _darkTextSecondary = Color(0xFFAAAAAA);
  static const _darkTextHint = Color(0xFF666666);

  static final lightTheme = ThemeData(
    useMaterial3: true,
    colorScheme: const ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.primaryColor,
      onPrimary: Colors.white,
      primaryContainer: Color(0xFFFFE0B2),
      onPrimaryContainer: AppColors.secondaryColor,
      secondary: Color(0xFFFFA040),
      onSecondary: Colors.white,
      secondaryContainer: Color(0xFFF5F5F5),
      onSecondaryContainer: AppColors.secondaryColor,
      surface: Colors.white,
      onSurface: AppColors.secondaryColor,
      surfaceContainerHighest: Color(0xFFF0F0F0),
      error: Color(0xFFB00020),
      onError: Colors.white,
      outline: Color(0xFFE0E0E0),
      shadow: Colors.black,
      scrim: Colors.black54,
      inverseSurface: AppColors.secondaryColor,
      onInverseSurface: Colors.white,
      inversePrimary: AppColors.primaryColor,
    ),
    scaffoldBackgroundColor: Colors.white,
    fontFamily: GoogleFonts.inter().fontFamily,
    textTheme: TextTheme(
      bodyLarge: AppTextStyle.whiteSemiBold32.copyWith(
        color: AppColors.secondaryColor,
      ),
      bodyMedium: AppTextStyle.blackMedium24,
      bodySmall: AppTextStyle.blackRegular14C12,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      foregroundColor: AppColors.secondaryColor,
      surfaceTintColor: Colors.transparent,
      shadowColor: Colors.transparent,
      elevation: 0,
      centerTitle: false,
      iconTheme: IconThemeData(color: AppColors.secondaryColor),
      titleTextStyle: TextStyle(
        color: AppColors.secondaryColor,
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: Colors.white,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Colors.white,
      selectedItemColor: AppColors.primaryColor,
      unselectedItemColor: Color(0xFF999999),
      type: BottomNavigationBarType.fixed,
      elevation: 0,
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: Colors.white,
      indicatorColor: AppColors.primaryColor.withValues(alpha: 0.15),
      iconTheme: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return const IconThemeData(color: AppColors.primaryColor);
        }
        return const IconThemeData(color: Color(0xFF999999));
      }),
    ),
    cardTheme: CardThemeData(
      color: Colors.white,
      surfaceTintColor: Colors.transparent,
      shadowColor: Colors.black12,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: Color(0xFFE0E0E0), width: 0.5),
      ),
    ),
    drawerTheme: const DrawerThemeData(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      titleTextStyle: const TextStyle(
        color: AppColors.secondaryColor,
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
      contentTextStyle: TextStyle(
        color: AppColors.secondaryColor.withValues(alpha: 0.7),
        fontSize: 14,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFFF5F5F5),
      hintStyle: const TextStyle(color: Color(0xFF999999)),
      labelStyle: const TextStyle(color: AppColors.secondaryColor),
      prefixIconColor: const Color(0xFF999999),
      suffixIconColor: const Color(0xFF999999),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.primaryColor, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFB00020)),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primaryColor,
        foregroundColor: Colors.white,
        disabledBackgroundColor: const Color(0xFFE0E0E0),
        disabledForegroundColor: const Color(0xFF999999),
        elevation: 0,
        shadowColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.primaryColor,
        side: const BorderSide(color: AppColors.primaryColor, width: 1.5),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: AppColors.primaryColor),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((states) {
        return states.contains(WidgetState.selected)
            ? AppColors.primaryColor
            : const Color(0xFF999999);
      }),
      trackColor: WidgetStateProperty.resolveWith((states) {
        return states.contains(WidgetState.selected)
            ? AppColors.primaryColor.withValues(alpha: 0.5)
            : const Color(0xFFE0E0E0);
      }),
    ),
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        return states.contains(WidgetState.selected)
            ? AppColors.primaryColor
            : Colors.transparent;
      }),
      checkColor: WidgetStateProperty.all(Colors.white),
      side: const BorderSide(color: Color(0xFFE0E0E0), width: 1.5),
    ),
    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        return states.contains(WidgetState.selected)
            ? AppColors.primaryColor
            : const Color(0xFF999999);
      }),
    ),
    iconTheme: const IconThemeData(color: AppColors.secondaryColor),
    dividerColor: const Color(0xFFE0E0E0),
    dividerTheme: const DividerThemeData(
      color: Color(0xFFE0E0E0),
      thickness: 0.5,
    ),
    listTileTheme: const ListTileThemeData(
      tileColor: Colors.transparent,
      textColor: AppColors.secondaryColor,
      iconColor: Color(0xFF999999),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: const Color(0xFFF5F5F5),
      labelStyle: const TextStyle(color: AppColors.secondaryColor),
      side: const BorderSide(color: Color(0xFFE0E0E0)),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: AppColors.secondaryColor,
      contentTextStyle: const TextStyle(color: Colors.white),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      behavior: SnackBarBehavior.floating,
    ),
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: AppColors.primaryColor,
    ),
    tabBarTheme: const TabBarThemeData(
      labelColor: AppColors.primaryColor,
      unselectedLabelColor: Color(0xFF999999),
      indicatorColor: AppColors.primaryColor,
      dividerColor: Color(0xFFE0E0E0),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColors.primaryColor,
      foregroundColor: Colors.white,
      elevation: 4,
    ),
    popupMenuTheme: PopupMenuThemeData(
      color: Colors.white,
      surfaceTintColor: Colors.transparent,
      textStyle: const TextStyle(color: AppColors.secondaryColor),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: Color(0xFFE0E0E0)),
      ),
    ),
  );

  static final darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: ColorScheme(
      brightness: Brightness.dark,
      primary: AppColors.whiteColor,
      onPrimary: Colors.white,
      primaryContainer: AppColors.primaryColor.withValues(alpha: 0.15),
      onPrimaryContainer: _darkTextPrimary,
      secondary: AppColors.primaryColor.withValues(alpha: 0.7),
      onSecondary: Colors.white,
      secondaryContainer: _darkElevated,
      onSecondaryContainer: _darkTextSecondary,
      surface: _darkSurface,
      onSurface: _darkTextPrimary,
      surfaceContainerHighest: _darkCard,
      error: const Color(0xFFCF6679),
      onError: Colors.white,
      outline: _darkBorder,
      shadow: Colors.white,
      scrim: Colors.black87,
      inverseSurface: _darkTextPrimary,
      onInverseSurface: _darkBackground,
      inversePrimary: AppColors.primaryColor,
    ),
    scaffoldBackgroundColor: _darkBackground,
    fontFamily: GoogleFonts.inter().fontFamily,
    textTheme: TextTheme(
      bodyLarge: AppTextStyle.whiteSemiBold32.copyWith(color: _darkTextPrimary),
      bodyMedium: AppTextStyle.blackMedium24.copyWith(
        color: _darkTextSecondary,
      ),
      bodySmall: AppTextStyle.blackRegular14C12.copyWith(color: _darkTextHint),
      displayLarge: const TextStyle(color: _darkTextPrimary),
      displayMedium: const TextStyle(color: _darkTextPrimary),
      displaySmall: const TextStyle(color: _darkTextPrimary),
      headlineLarge: const TextStyle(color: _darkTextPrimary),
      headlineMedium: const TextStyle(color: _darkTextPrimary),
      headlineSmall: const TextStyle(color: _darkTextPrimary),
      titleLarge: const TextStyle(color: _darkTextPrimary),
      titleMedium: const TextStyle(color: _darkTextSecondary),
      titleSmall: const TextStyle(color: _darkTextSecondary),
      labelLarge: const TextStyle(color: _darkTextPrimary),
      labelMedium: const TextStyle(color: _darkTextSecondary),
      labelSmall: const TextStyle(color: _darkTextHint),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: _darkSurface,
      foregroundColor: _darkTextPrimary,
      surfaceTintColor: Colors.transparent,
      shadowColor: Colors.transparent,
      elevation: 0,
      centerTitle: false,
      iconTheme: IconThemeData(color: _darkTextPrimary),
      titleTextStyle: TextStyle(
        color: _darkTextPrimary,
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarColor: _darkBackground,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: _darkSurface,
      selectedItemColor: AppColors.primaryColor,
      unselectedItemColor: _darkTextHint,
      type: BottomNavigationBarType.fixed,
      elevation: 0,
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: _darkSurface,
      indicatorColor: AppColors.primaryColor.withValues(alpha: 0.2),
      iconTheme: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return const IconThemeData(color: AppColors.primaryColor);
        }
        return const IconThemeData(color: _darkTextHint);
      }),
    ),
    cardTheme: CardThemeData(
      color: _darkCard,
      surfaceTintColor: Colors.transparent,
      shadowColor: Colors.black54,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: _darkBorder, width: 0.5),
      ),
    ),
    drawerTheme: const DrawerThemeData(
      backgroundColor: _darkSurface,
      surfaceTintColor: Colors.transparent,
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: _darkCard,
      surfaceTintColor: Colors.transparent,
      titleTextStyle: const TextStyle(
        color: _darkTextPrimary,
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
      contentTextStyle: const TextStyle(
        color: _darkTextSecondary,
        fontSize: 14,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: _darkCard,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: _darkElevated,
      hintStyle: const TextStyle(color: _darkTextHint),
      labelStyle: const TextStyle(color: _darkTextSecondary),
      prefixIconColor: _darkTextSecondary,
      suffixIconColor: _darkTextSecondary,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: _darkBorder),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: _darkBorder),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.primaryColor, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFCF6679)),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primaryColor,
        foregroundColor: Colors.white,
        disabledBackgroundColor: _darkElevated,
        disabledForegroundColor: _darkTextHint,
        elevation: 0,
        shadowColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.primaryColor,
        side: const BorderSide(color: AppColors.primaryColor, width: 1.5),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: AppColors.primaryColor),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((states) {
        return states.contains(WidgetState.selected)
            ? AppColors.primaryColor
            : _darkTextHint;
      }),
      trackColor: WidgetStateProperty.resolveWith((states) {
        return states.contains(WidgetState.selected)
            ? AppColors.primaryColor.withValues(alpha: 0.7)
            : _darkElevated;
      }),
    ),
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        return states.contains(WidgetState.selected)
            ? AppColors.primaryColor
            : Colors.transparent;
      }),
      checkColor: WidgetStateProperty.all(Colors.white),
      side: const BorderSide(color: _darkBorder, width: 1.5),
    ),
    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        return states.contains(WidgetState.selected)
            ? AppColors.primaryColor
            : _darkTextHint;
      }),
    ),
    iconTheme: const IconThemeData(color: _darkTextPrimary),
    dividerColor: _darkBorder,
    dividerTheme: const DividerThemeData(color: _darkBorder, thickness: 0.5),
    listTileTheme: const ListTileThemeData(
      tileColor: Colors.transparent,
      textColor: _darkTextPrimary,
      iconColor: _darkTextSecondary,
    ),
    chipTheme: ChipThemeData(
      backgroundColor: _darkElevated,
      labelStyle: const TextStyle(color: _darkTextSecondary),
      side: const BorderSide(color: _darkBorder),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: _darkElevated,
      contentTextStyle: const TextStyle(color: _darkTextPrimary),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      behavior: SnackBarBehavior.floating,
    ),
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: AppColors.primaryColor,
    ),
    tabBarTheme:const TabBarThemeData(
      labelColor: AppColors.primaryColor,
      unselectedLabelColor: _darkTextHint,
      indicatorColor: AppColors.primaryColor,
      dividerColor: _darkBorder,
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColors.primaryColor,
      foregroundColor: Colors.white,
      elevation: 4,
    ),
    popupMenuTheme: PopupMenuThemeData(
      color: _darkCard,
      surfaceTintColor: Colors.transparent,
      textStyle: const TextStyle(color: _darkTextPrimary),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: _darkBorder),
      ),
    ),
  );
}