import 'package:doctor_hunt/core/theme/styles/app_colors.dart';
import 'package:doctor_hunt/features/popular_doctor/components/index.dart';
import 'package:flutter/material.dart';

class DoctorListingScreen extends StatelessWidget {
  const DoctorListingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGreyColor,
      body: SafeArea(
        child: Column(
          children: [
            // Custom App Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.04),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.arrow_back_ios_new,
                      size: 18,
                      color: AppColors.secondaryColor,
                    ),
                  ),
                  const Icon(
                    Icons.search,
                    size: 24,
                    color: AppColors.secondaryColor,
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),
                    // Popular Doctor Title
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Popular Doctor',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textDarkGrey,
                            ),
                          ),
                          Row(
                            children: const [
                              Text(
                                'See all',
                                style: TextStyle(
                                  color: AppColors.secondaryColor,
                                  fontSize: 13,
                                ),
                              ),
                              Icon(
                                Icons.chevron_right,
                                size: 18,
                                color: AppColors.secondaryColor,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    // Horizontal List
                    SizedBox(
                      height: 235,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.only(left: 20, bottom: 10),
                        children: const [
                          PopularDoctorCard(
                            name: 'Dr. Truluck Nik',
                            specialty: 'Medicine Specialist',
                            rating: 4,
                            image: 'assets/dr1.jpg',
                          ),
                          PopularDoctorCard(
                            name: 'Dr. Tranquilli',
                            specialty: 'Patheology Specialist',
                            rating: 3,
                            image: 'assets/dr2.jpg',
                          ),
                          PopularDoctorCard(
                            name: 'Dr. Tru',
                            specialty: 'Medicine Specialist',
                            rating: 2,
                            image: 'assets/dr3.jpg',
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 25),
                    // Category Title
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: Text(
                        'Category',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textDarkGrey,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Vertical List
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        children: const [
                          CategoryDoctorCard(
                            name: 'Dr. Pediatrician',
                            specialty: 'Specialist Cardiologist',
                            rating: 2.4,
                            views: 2475,
                            isFav: true,
                          ),
                          CategoryDoctorCard(
                            name: 'Dr. Mistry Brick',
                            specialty: 'Specialist Dentist',
                            rating: 2.8,
                            views: 2893,
                            isFav: false,
                          ),
                          CategoryDoctorCard(
                            name: 'Dr. Ether Wall',
                            specialty: 'Specialist Cancer',
                            rating: 2.7,
                            views: 2754,
                            isFav: true,
                          ),
                          CategoryDoctorCard(
                            name: 'Dr. Johan smith',
                            specialty: 'Specialist cardiologist',
                            rating: 0,
                            views: 0,
                            isFav: false,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
