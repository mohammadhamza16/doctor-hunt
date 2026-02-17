import 'package:doctor_hunt/core/router/route_names.dart';
import 'package:doctor_hunt/core/theme/styles/app_colors.dart';
import 'package:doctor_hunt/core/theme/styles/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SectionHeader extends StatelessWidget {
  final String title;
  final bool showSeeAll;

  const SectionHeader({
    super.key,
    required this.title,
    this.showSeeAll = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 15.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: AppTextStyle.heading4.copyWith(
              color: AppColors.textDarkGrey,
            ),
          ),
          if (showSeeAll)
            GestureDetector(
              onTap: () {
                if (title == 'Popular Doctor') {
                  Navigator.pushNamed(context, RouteNames.popularDoctor);
                } else if (title == 'Feature Doctor') {
                  Navigator.pushNamed(context, RouteNames.findDoctor);
                } else if (title == 'My Recent Doctors') {
                  Navigator.pushNamed(context, RouteNames.myDoctors);
                }
              },
              child: Row(
                children: [
                  Text(
                    'See all',
                    style: AppTextStyle.caption.copyWith(
                      color: AppColors.secondaryColor,
                    ),
                  ),
                  Icon(
                    Icons.chevron_right,
                    color: AppColors.secondaryColor,
                    size: 16.sp,
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
