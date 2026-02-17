import 'package:doctor_hunt/core/theme/styles/app_colors.dart';
import 'package:doctor_hunt/core/theme/styles/app_text_style.dart';
import 'package:doctor_hunt/features/my_doctors/components/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MyDoctorsView extends StatelessWidget {
  const MyDoctorsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leadingWidth: 56.w,
        leading: Padding(
          padding: EdgeInsets.only(left: 16.w, top: 8.h, bottom: 8.h),
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.whiteColor,
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: IconButton(
              icon: Icon(Icons.arrow_back_ios_new, size: 16.sp),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ),
        title: Text(
          'My Doctors',
          style: AppTextStyle.heading1.copyWith(
            fontSize: 18.sp,
            fontWeight: FontWeight.w500,
            color: AppColors.textDarkGrey,
          ),
        ),
        centerTitle: false,
      ),
      body: const Column(children: [DoctorSearch(), DoctorList()]),
    );
  }
}
