import 'package:doctor_hunt/core/theme/styles/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppIconStyles {
  /// Large icon style
  static IconThemeData largeIconTheme() {
    return IconThemeData(color: AppColors.primaryColor, size: 32.sp);
  }

  /// Medium icon style
  static IconThemeData mediumIconTheme() {
    return IconThemeData(color: AppColors.primaryColor, size: 24.sp);
  }

  /// Small icon style
  static IconThemeData smallIconTheme() {
    return IconThemeData(color: AppColors.secondaryColor, size: 18.sp);
  }

  /// Icon button style for actions
  static ButtonStyle iconButtonStyle() {
    return IconButton.styleFrom(
      iconSize: 24.sp,
      padding: EdgeInsets.all(8.r),
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
    );
  }

  /// Leading icon button (for back buttons, etc.)
  static ButtonStyle leadingIconButtonStyle() {
    return IconButton.styleFrom(
      iconSize: 24.sp,
      padding: EdgeInsets.all(8.r),
      foregroundColor: AppColors.blackColor,
    );
  }

  /// Prefix icon style for text fields
  static Icon prefixIcon(IconData icon) {
    return Icon(icon, color: AppColors.secondaryColor, size: 20.sp);
  }

  /// Suffix icon style for text fields
  static Icon suffixIcon(IconData icon) {
    return Icon(icon, color: AppColors.secondaryColor, size: 20.sp);
  }

  /// Social media icon style
  static Icon socialIcon(IconData icon) {
    return Icon(icon, color: AppColors.primaryColor, size: 20.sp);
  }
}
