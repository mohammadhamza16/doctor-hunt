import 'package:flutter/material.dart';
import 'package:doctor_hunt/features/my_doctors/components/doctor_card.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MyRecentDoctorsList extends StatelessWidget {
  const MyRecentDoctorsList({super.key});

  @override
  Widget build(BuildContext context) {
    // Recently appointed doctors
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        children: [
          DoctorCard(
            name: 'Dr. Shruti Kedia',
            specialty: 'Tooths Dentist',
            experience: '7 Years experience',
            percentage: '87%',
            stories: '69 Patient Stories',
            nextAvailable: '10:00 AM tomorrow',
            image: '',
            isFavorite: true,
          ),
          SizedBox(height: 12),
          DoctorCard(
            name: 'Dr. Watamaniuk',
            specialty: 'Cardiologist',
            experience: '9 Years experience',
            percentage: '94%',
            stories: '124 Patient Stories',
            nextAvailable: '2:00 PM today',
            image: '',
            isFavorite: false,
          ),
        ],
      ),
    );
  }
}
