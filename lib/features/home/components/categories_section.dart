import 'package:doctor_hunt/core/router/route_names.dart';
import 'package:doctor_hunt/core/theme/styles/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CategoriesSection extends StatelessWidget {
  const CategoriesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      {
        'icon': Icons.health_and_safety_outlined,
        'color': AppColors.iconBlueColor,
        'route': RouteNames.diagnostic,
      },
      {
        'icon': Icons.favorite_border,
        'color': AppColors.iconGreenColor,
        'route': null,
      },
      {
        'icon': Icons.visibility_outlined,
        'color': AppColors.iconOrangeColor,
        'route': null,
      },
      {
        'icon': Icons.accessibility_new_outlined,
        'color': AppColors.iconRedColor,
        'route': null,
      },
    ];

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: categories.map((cat) {
          return GestureDetector(
            onTap: () {
              final route = cat['route'] as String?;
              if (route != null) {
                Navigator.pushNamed(context, route);
              }
            },
            child: Container(
              width: 76.r,
              height: 76.r,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.r),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    (cat['color'] as Color).withValues(alpha: 0.8),
                    cat['color'] as Color,
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: (cat['color'] as Color).withValues(alpha: 0.25),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Icon(
                cat['icon'] as IconData,
                color: AppColors.whiteColor,
                size: 34.sp,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
