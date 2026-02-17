import 'package:doctor_hunt/core/router/route_names.dart';
import 'package:doctor_hunt/core/theme/styles/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FeatureDoctorList extends StatelessWidget {
  const FeatureDoctorList({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 140.h,
      child: ListView.builder(
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: 4,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () => Navigator.pushNamed(context, RouteNames.doctorDetails),
            child: Container(
              width: 100.w,
              margin: EdgeInsets.symmetric(horizontal: 5.w, vertical: 5.h),
              padding: EdgeInsets.all(10.r),
              decoration: BoxDecoration(
                color: AppColors.whiteColor,
                borderRadius: BorderRadius.circular(12.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.02),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Icon(
                        index % 2 == 0 ? Icons.favorite_border : Icons.favorite,
                        size: 14.sp,
                        color: index % 2 == 0
                            ? AppColors.secondaryColor
                            : AppColors.errorColor,
                      ),
                      Row(
                        children: [
                          Icon(
                            Icons.star,
                            color: AppColors.starColor,
                            size: 12.sp,
                          ),
                          SizedBox(width: 2.w),
                          Text(
                            '3.7',
                            style: TextStyle(
                              fontSize: 10.sp,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 6.h),
                  CircleAvatar(
                    radius: 25.r,
                    backgroundColor: Colors.grey[300],
                    child: Icon(Icons.person, color: Colors.grey[600]),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    'Dr. Crick',
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textDarkGrey,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    '\$ 25.00/ hours',
                    style: TextStyle(
                      fontSize: 9.sp,
                      color: AppColors.secondaryColor,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
