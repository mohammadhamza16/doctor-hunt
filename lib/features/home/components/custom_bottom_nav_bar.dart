import 'package:doctor_hunt/core/router/route_names.dart';
import 'package:doctor_hunt/core/theme/styles/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomBottomNavBar extends StatelessWidget {
  const CustomBottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 25,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: BottomAppBar(
        color: Colors.transparent,
        elevation: 0,
        height: 70.h,
        notchMargin: 8.r,
        shape: const CircularNotchedRectangle(),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(
              onPressed: () =>
                  Navigator.pushNamed(context, RouteNames.favDoctor),
              icon: Icon(
                Icons.favorite_border,
                color: AppColors.secondaryColor,
                size: 26.sp,
              ),
            ),
            IconButton(
              onPressed: () =>
                  Navigator.pushNamed(context, RouteNames.medicalRecord),
              icon: Icon(
                Icons.menu_book_outlined,
                color: AppColors.secondaryColor,
                size: 26.sp,
              ),
            ),
            SizedBox(width: 48.w),
            IconButton(
              onPressed: () {},
              icon: Icon(
                Icons.chat_bubble_outline_rounded,
                color: AppColors.secondaryColor,
                size: 24.sp,
              ),
            ),
            IconButton(
              onPressed: () =>
                  Navigator.pushNamed(context, RouteNames.settings),
              icon: Icon(
                Icons.person_outline_rounded,
                color: AppColors.secondaryColor,
                size: 28.sp,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
