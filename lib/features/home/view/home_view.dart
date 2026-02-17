import 'package:doctor_hunt/features/home/components/home_index.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const HomeHeader(),
            SizedBox(height: 48.h),
            const SectionHeader(title: "My Recent Doctors", showSeeAll: true),
            const MyRecentDoctorsList(),
            SizedBox(height: 20.h),
            const SectionHeader(title: "Available Now"),
            const AvailableNowList(),
            SizedBox(height: 20.h),
            const CategoriesSection(),
            SizedBox(height: 25.h),
            const SectionHeader(title: "Popular Doctor", showSeeAll: true),
            const PopularDoctorList(),
            SizedBox(height: 15.h),
            const SectionHeader(title: "Feature Doctor", showSeeAll: true),
            const FeatureDoctorList(),
            SizedBox(height: 110.h),
          ],
        ),
      ),
      extendBody: true,
      bottomNavigationBar: const CustomBottomNavBar(),
      floatingActionButton: Container(
        height: 60.r,
        width: 60.r,
        decoration: const BoxDecoration(
          color: Color(0xFF0EBE7F),
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Color(0x400EBE7F),
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Icon(Icons.home, color: Colors.white, size: 30.sp),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}
