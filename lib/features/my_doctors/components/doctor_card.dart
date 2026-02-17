import 'package:doctor_hunt/core/router/route_names.dart';
import 'package:doctor_hunt/core/theme/styles/app_colors.dart';
import 'package:doctor_hunt/core/theme/styles/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DoctorCard extends StatelessWidget {
  final String name;
  final String specialty;
  final String experience;
  final String percentage;
  final String stories;
  final String nextAvailable;
  final String image;
  final bool isFavorite;

  const DoctorCard({
    super.key,
    required this.name,
    required this.specialty,
    required this.experience,
    required this.percentage,
    required this.stories,
    required this.nextAvailable,
    required this.image,
    required this.isFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, RouteNames.doctorDetails),
      child: Container(
        margin: EdgeInsets.only(bottom: 12.h),
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          color: AppColors.whiteColor,
          borderRadius: BorderRadius.circular(12.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 15,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8.r),
                  child: image.isEmpty
                      ? Container(
                          width: 82.w,
                          height: 82.h,
                          color: Colors.grey[300],
                          child: Center(
                            child: Icon(
                              Icons.person,
                              color: Colors.grey[600],
                              size: 30.sp,
                            ),
                          ),
                        )
                      : Image.asset(
                          image,
                          width: 82.w,
                          height: 82.h,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              Container(
                                width: 82.w,
                                height: 82.h,
                                color: Colors.grey[300],
                                child: Center(
                                  child: Icon(
                                    Icons.person,
                                    color: Colors.grey[600],
                                    size: 30.sp,
                                  ),
                                ),
                              ),
                        ),
                ),
                SizedBox(width: 14.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            name,
                            style: AppTextStyle.heading1.copyWith(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w700,
                              letterSpacing: -0.5,
                            ),
                          ),
                          Icon(
                            isFavorite ? Icons.favorite : Icons.favorite_border,
                            color: isFavorite
                                ? AppColors.errorColor
                                : AppColors.secondaryColor.withValues(
                                    alpha: 0.4,
                                  ),
                            size: 18.sp,
                          ),
                        ],
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        specialty,
                        style: TextStyle(
                          color: AppColors.successGreen,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        experience,
                        style: TextStyle(
                          color: AppColors.secondaryColor,
                          fontSize: 12.sp,
                        ),
                      ),
                      SizedBox(height: 10.h),
                      Row(
                        children: [
                          _buildStat(percentage),
                          SizedBox(width: 16.w),
                          _buildStat(stories),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Next Available',
                      style: TextStyle(
                        color: AppColors.successGreen,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    RichText(
                      text: TextSpan(
                        style: TextStyle(
                          color: AppColors.secondaryColor,
                          fontSize: 12.sp,
                        ),
                        children: [
                          TextSpan(
                            text: nextAvailable.split(' ')[0],
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: AppColors.secondaryColor,
                              fontSize: 12.sp,
                            ),
                          ),
                          TextSpan(
                            text:
                                ' ${nextAvailable.split(' ').sublist(1).join(' ')}',
                          ),
                        ],
                      ),
                    ),
                    Text(
                      nextAvailable,
                      style: TextStyle(
                        color: AppColors.secondaryColor,
                        fontSize: 12.sp,
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  width: 100.w,
                  height: 32.h,
                  child: ElevatedButton(
                    onPressed: () =>
                        Navigator.pushNamed(context, RouteNames.doctorDetails),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.successGreen,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4.r),
                      ),
                    ),
                    child: Text(
                      'Book Now',
                      style: TextStyle(
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStat(String label) {
    return Row(
      children: [
        Container(
          width: 8.w,
          height: 8.w,
          decoration: BoxDecoration(
            color: AppColors.successGreen,
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(width: 6.w),
        Text(
          label,
          style: TextStyle(
            color: AppColors.secondaryColor,
            fontSize: 11.sp,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}
