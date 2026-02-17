import 'package:doctor_hunt/features/my_doctors/components/doctor_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DoctorList extends StatelessWidget {
  const DoctorList({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        physics: const BouncingScrollPhysics(),
        children: const [
          DoctorCard(
            name: 'Dr. Shruti Kedia',
            specialty: 'Tooths Dentist',
            experience: '7 Years experience',
            percentage: '87%',
            stories: '69 Patient Stories',
            nextAvailable: '10:00 AM tomorrow',
            image: 'assets/images/doctor1.png',
            isFavorite: true,
          ),
          DoctorCard(
            name: 'Dr. Watamaniuk',
            specialty: 'Tooths Dentist',
            experience: '9 Years experience',
            percentage: '74%',
            stories: '78 Patient Stories',
            nextAvailable: '12:00 PM tomorrow',
            image: 'assets/images/doctor2.png',
            isFavorite: false,
          ),
          DoctorCard(
            name: 'Dr. Crownover',
            specialty: 'Tooths Dentist',
            experience: '5 Years experience',
            percentage: '59%',
            stories: '86 Patient Stories',
            nextAvailable: '11:00 AM tomorrow',
            image: 'assets/images/doctor3.png',
            isFavorite: true,
          ),
          DoctorCard(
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
      ),
    );
  }
}
