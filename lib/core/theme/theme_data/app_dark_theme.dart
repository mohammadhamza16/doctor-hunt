import 'package:doctor_hunt/core/theme/styles/app_colors.dart';
import 'package:doctor_hunt/core/theme/styles/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppDarkTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      useMaterial3: true,

      // App Bar Theme - Sleek and modern
      appBarTheme: AppBarTheme(
        backgroundColor: const Color(0xFF0A0A0A),
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.whiteColor),
        titleTextStyle: TextStyle(
          color: AppColors.whiteColor,
          fontSize: 20.sp,
          fontWeight: FontWeight.w600,
        ),
        shadowColor: Colors.black.withOpacity(0.3),
      ),

      // Scaffold Background - Deep OLED black
      scaffoldBackgroundColor: const Color(0xFF0A0A0A),

      // Card Theme - Elevated surface with subtle shadow
      cardTheme: CardThemeData(
        color: const Color(0xFF1E1E1E),
        elevation: 2,
        shadowColor: Colors.black.withOpacity(0.5),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      ),

      // Bottom Navigation Bar - Sleek with glass effect
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: const Color(0xFF1A1A1A),
        selectedItemColor: AppColors.primaryColor,
        unselectedItemColor: const Color(0xFF808080),
        type: BottomNavigationBarType.fixed,
        selectedIconTheme: IconThemeData(
          color: AppColors.primaryColor,
          size: 28.sp,
        ),
        unselectedIconTheme: IconThemeData(
          color: const Color(0xFF808080),
          size: 24.sp,
        ),
        selectedLabelStyle: TextStyle(
          fontSize: 12.sp,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: TextStyle(
          fontSize: 11.sp,
          fontWeight: FontWeight.w400,
        ),
        elevation: 8,
      ),

      // Color Scheme - Vibrant primary with dark surfaces
      colorScheme: ColorScheme.dark(
        primary: AppColors.primaryColor,
        secondary: const Color(0xFF808080),
        surface: const Color(0xFF1E1E1E),
        background: const Color(0xFF0A0A0A),
        error: AppColors.errorColor,
        onPrimary: AppColors.whiteColor,
        onSecondary: AppColors.whiteColor,
        onSurface: AppColors.whiteColor,
        onBackground: AppColors.whiteColor,
        onError: AppColors.whiteColor,
        brightness: Brightness.dark,
      ),

      // Text Theme - High contrast and readable
      textTheme: TextTheme(
        headlineLarge: AppTextStyle.heading1.copyWith(
          color: AppColors.whiteColor,
          fontWeight: FontWeight.bold,
        ),
        headlineMedium: AppTextStyle.heading2.copyWith(
          color: AppColors.whiteColor,
          fontWeight: FontWeight.w600,
        ),
        bodyLarge: AppTextStyle.bodyText1.copyWith(
          color: const Color(0xFFE0E0E0),
        ),
        bodyMedium: AppTextStyle.bodyText2.copyWith(
          color: const Color(0xFFC0C0C0),
        ),
        bodySmall: AppTextStyle.bodyText2.copyWith(
          color: const Color(0xFFA0A0A0),
          fontSize: 12.sp,
        ),
        displayLarge: AppTextStyle.displayLarge.copyWith(
          color: AppColors.whiteColor,
        ),
        displayMedium: AppTextStyle.displayMedium.copyWith(
          color: AppColors.whiteColor,
        ),
        displaySmall: AppTextStyle.displaySmall.copyWith(
          color: const Color(0xFFE0E0E0),
        ),
        labelLarge: TextStyle(
          color: AppColors.whiteColor,
          fontSize: 14.sp,
          fontWeight: FontWeight.w500,
        ),
      ),

      // Elevated Button - Vibrant primary color
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryColor,
          foregroundColor: AppColors.whiteColor,
          textStyle: AppTextStyle.buttonText.copyWith(
            fontWeight: FontWeight.w600,
          ),
          elevation: 4,
          shadowColor: AppColors.primaryColor.withOpacity(0.4),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 14.h),
        ),
      ),

      // Text Button Theme
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.primaryColor,
          textStyle: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600),
        ),
      ),

      // Outlined Button Theme
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primaryColor,
          side: BorderSide(color: AppColors.primaryColor, width: 1.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 14.h),
        ),
      ),

      // Input Decoration - Modern with good contrast
      inputDecorationTheme: InputDecorationTheme(
        hintStyle: TextStyle(color: const Color(0xFF808080), fontSize: 14.sp),
        labelStyle: TextStyle(color: const Color(0xFFA0A0A0), fontSize: 14.sp),
        prefixIconColor: const Color(0xFF808080),
        suffixIconColor: const Color(0xFF808080),
        filled: true,
        fillColor: const Color(0xFF1A1A1A),
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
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
          borderSide: BorderSide(color: AppColors.primaryColor, width: 2.0),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: const BorderSide(color: AppColors.errorColor, width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: const BorderSide(color: AppColors.errorColor, width: 2.0),
        ),
      ),

      // Icon Button Theme
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          iconSize: 24.sp,
          padding: EdgeInsets.all(8.r),
          foregroundColor: AppColors.whiteColor,
        ),
      ),

      // Divider Theme - Subtle separation
      dividerTheme: DividerThemeData(
        color: const Color(0xFF2A2A2A),
        thickness: 1,
        space: 1,
      ),

      // Chip Theme - Modern chips
      chipTheme: ChipThemeData(
        backgroundColor: const Color(0xFF252525),
        selectedColor: AppColors.primaryColor.withOpacity(0.2),
        labelStyle: TextStyle(color: AppColors.whiteColor, fontSize: 13.sp),
        secondaryLabelStyle: TextStyle(
          color: const Color(0xFFA0A0A0),
          fontSize: 12.sp,
        ),
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
      ),

      // Dialog Theme - Elevated and modern
      dialogTheme: DialogThemeData(
        backgroundColor: const Color(0xFF1E1E1E),
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        titleTextStyle: TextStyle(
          color: AppColors.whiteColor,
          fontSize: 20.sp,
          fontWeight: FontWeight.w600,
        ),
        contentTextStyle: TextStyle(
          color: const Color(0xFFE0E0E0),
          fontSize: 14.sp,
        ),
      ),

      // Bottom Sheet Theme
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: const Color(0xFF1E1E1E),
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
        ),
      ),

      // Switch Theme - Vibrant toggle
      switchTheme: SwitchThemeData(
        thumbColor: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.selected)) {
            return AppColors.whiteColor;
          }
          return const Color(0xFF808080);
        }),
        trackColor: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.selected)) {
            return AppColors.primaryColor;
          }
          return const Color(0xFF404040);
        }),
      ),

      // Progress Indicator Theme
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.primaryColor,
      ),

      // Floating Action Button Theme
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppColors.primaryColor,
        foregroundColor: AppColors.whiteColor,
        elevation: 6,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
      ),
    );
  }
}
