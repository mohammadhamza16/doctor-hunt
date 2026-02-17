import 'package:doctor_hunt/core/router/route_names.dart';
import 'package:doctor_hunt/features/onboarding/model/on_boarding_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class OnBoardingPage extends StatelessWidget {
  const OnBoardingPage({
    super.key,
    required this.onBoardingData,
    required this.pageController,
    required this.currentIndex,
  });

  final List<OnBoardingModel> onBoardingData;
  final PageController pageController;
  final int currentIndex;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Column(
        children: [
          Spacer(),
          ClipOval(
            child: Container(
              width: 300.w,
              height: 300.h,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(onBoardingData[currentIndex].image),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          Gap(40.h),
          Text(
            onBoardingData[currentIndex].title,
            style: Theme.of(
              context,
            ).textTheme.headlineLarge?.copyWith(fontSize: 24.sp),
            textAlign: TextAlign.center,
          ),
          Gap(16.h),
          Text(
            onBoardingData[currentIndex].subTitle,
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(fontSize: 14.sp),
            textAlign: TextAlign.center,
          ),
          Gap(65.h),
          SizedBox(
            width: 295.w,
            height: 50.h,
            child: ElevatedButton(
              onPressed: () {
                nextButtonLogic(context);
              },
              child: Text(currentIndex == 2 ? "Get Started" : "Next"),
            ),
          ),
          Gap(20.h),
          currentIndex == 2
              ? SizedBox.shrink()
              : TextButton(
                  onPressed: () {
                    Navigator.pushReplacementNamed(
                      context,
                      RouteNames.register,
                    );
                  },
                  child: Text(
                    'Skip',
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall?.copyWith(fontSize: 14.sp),
                  ),
                ),
          Gap(34.h),
        ],
      ),
    );
  }

  void nextButtonLogic(BuildContext context) {
    if (currentIndex < onBoardingData.length - 1) {
      pageController.animateToPage(
        currentIndex + 1,
        curve: Curves.easeInOut,
        duration: Duration(milliseconds: 500),
      );
    } else {
      Navigator.pushReplacementNamed(context, RouteNames.register);
    }
  }
}
