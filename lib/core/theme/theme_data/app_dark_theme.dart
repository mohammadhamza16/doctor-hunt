import 'package:doctor_hunt/core/theme/styles/app_colors.dart';
import 'package:doctor_hunt/core/theme/styles/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppDarkTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      appBarTheme: AppBarTheme(
        backgroundColor: const Color(0xFF1A1A1A),
        iconTheme: const IconThemeData(color: AppColors.whiteColor),
        titleTextStyle: const TextStyle(
          color: AppColors.whiteColor,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        elevation: 1,
      ),
      scaffoldBackgroundColor: const Color(0xFF0F0F0F),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: const Color(0xFF1A1A1A),
        selectedItemColor: AppColors.primaryColor,
        unselectedItemColor: const Color(0xFF676767),
        type: BottomNavigationBarType.fixed,
        selectedIconTheme: const IconThemeData(color: AppColors.primaryColor),
        unselectedIconTheme: const IconThemeData(color: Color(0xFF676767)),
      ),
      colorScheme: ColorScheme.dark(
        primary: AppColors.primaryColor,
        secondary: const Color(0xFF676767),
        error: AppColors.errorColor,
      ),
      textTheme: TextTheme(
        headlineLarge: AppTextStyle.heading1.copyWith(
          color: AppColors.whiteColor,
        ),
        bodySmall: AppTextStyle.bodyText2.copyWith(
          color: const Color(0xFFB0B0B0),
        ),
        displayLarge: AppTextStyle.displayLarge.copyWith(
          color: AppColors.whiteColor,
        ),
        displayMedium: AppTextStyle.displayMedium.copyWith(
          color: AppColors.whiteColor,
        ),
        displaySmall: AppTextStyle.displaySmall.copyWith(
          color: AppColors.whiteColor,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryColor,
          foregroundColor: AppColors.whiteColor,
          textStyle: AppTextStyle.buttonText,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        hintStyle: TextStyle(color: const Color(0xFF676767), fontSize: 14.sp),
        prefixIconColor: const Color(0xFF676767),
        suffixIconColor: const Color(0xFF676767),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: const BorderSide(color: Color(0xFF404040), width: 1.5),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: const BorderSide(color: Color(0xFF404040), width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: const BorderSide(
            color: AppColors.primaryColor,
            width: 2.0,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: const BorderSide(color: AppColors.errorColor, width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: const BorderSide(color: AppColors.errorColor, width: 2.0),
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        filled: true,
        fillColor: const Color(0xFF1A1A1A),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          iconSize: 24.sp,
          padding: EdgeInsets.all(8.r),
          foregroundColor: AppColors.whiteColor,
        ),
      ),
    );
  }
}
