import 'package:doctor_hunt/core/constants/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

class SplashContent extends StatelessWidget {
  const SplashContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(Assets.svgAppLogo, width: 100.w, height: 100.h),
          Gap(20.h),
          Text(
            'Doctor Hunt',
            style: Theme.of(
              context,
            ).textTheme.headlineLarge?.copyWith(fontSize: 32.sp),
          ),
        ],
      ),
    );
  }
}
