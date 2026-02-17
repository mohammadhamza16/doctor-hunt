import 'package:doctor_hunt/core/router/route_names.dart';
import 'package:doctor_hunt/core/theme/styles/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DoctorList extends StatelessWidget {
  final List<DoctorData> doctors;

  const DoctorList({
    super.key,
    this.doctors = const [
      DoctorData(
        name: 'Dr. Shruti Kedia',
        specialty: 'Tooths Dentist',
        experience: '7 Years experience',
        percentage: '87%',
        stories: '69 Patient Stories',
        nextAvailable: '10:00 AM tomorrow',
        image: 'assets/images/doctor1.png',
        isFavorite: true,
      ),
      DoctorData(
        name: 'Dr. Watamaniuk',
        specialty: 'Tooths Dentist',
        experience: '9 Years experience',
        percentage: '74%',
        stories: '78 Patient Stories',
        nextAvailable: '12:00 PM tomorrow',
        image: 'assets/images/doctor2.png',
        isFavorite: false,
      ),
      DoctorData(
        name: 'Dr. Crownover',
        specialty: 'Tooths Dentist',
        experience: '5 Years experience',
        percentage: '59%',
        stories: '86 Patient Stories',
        nextAvailable: '11:00 AM tomorrow',
        image: 'assets/images/doctor3.png',
        isFavorite: true,
      ),
      DoctorData(
        name: 'Dr. Balestra',
        specialty: 'Tooths Dentist',
        experience: '6 Years experience',
        percentage: '82%',
        stories: '42 Patient Stories',
        nextAvailable: '09:00 AM tomorrow',
        image: 'assets/images/doctor4.png',
        isFavorite: false,
      ),
    ],
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        physics: const BouncingScrollPhysics(),
        itemCount: doctors.length,
        separatorBuilder: (context, index) => SizedBox(height: 16.h),
        itemBuilder: (context, index) {
          final doctor = doctors[index];
          return DoctorCard(
            name: doctor.name,
            specialty: doctor.specialty,
            experience: doctor.experience,
            percentage: doctor.percentage,
            stories: doctor.stories,
            nextAvailable: doctor.nextAvailable,
            image: doctor.image,
            isFavorite: doctor.isFavorite,
          );
        },
      ),
    );
  }
}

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
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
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
                borderRadius: BorderRadius.circular(10.r),
                child: Image.asset(
                  image,
                  width: 70.w,
                  height: 70.h,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    width: 70.w,
                    height: 70.h,
                    color: Colors.grey[300],
                    child: Center(
                      child: Icon(
                        Icons.person,
                        color: Colors.grey[600],
                        size: 25,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            name,
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textDarkGrey,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Icon(
                          isFavorite ? Icons.favorite : Icons.favorite_border,
                          color: AppColors.errorColor,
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
    );
  }

  Widget _buildStat(String label) {
    return Row(
      children: [
        Container(
          width: 8.w,
          height: 8.w,
          decoration: const BoxDecoration(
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

class DoctorData {
  final String name;
  final String specialty;
  final String experience;
  final String percentage;
  final String stories;
  final String nextAvailable;
  final String image;
  final bool isFavorite;

  const DoctorData({
    required this.name,
    required this.specialty,
    required this.experience,
    required this.percentage,
    required this.stories,
    required this.nextAvailable,
    required this.image,
    required this.isFavorite,
  });
}
