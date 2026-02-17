import 'package:doctor_hunt/core/router/route_names.dart';
import 'package:doctor_hunt/core/theme/styles/app_colors.dart';
import 'package:flutter/material.dart';

class FavoriteDoctorList extends StatelessWidget {
  final List<FavoriteDoctorData> doctors;

  const FavoriteDoctorList({
    super.key,
    this.doctors = const [
      FavoriteDoctorData(
        name: 'Dr. Shruti Kedia',
        specialty: 'Teeth Dentist',
        rating: 4.5,
        image: 'assets/images/doctor1.png',
      ),
      FavoriteDoctorData(
        name: 'Dr. Watamaniuk',
        specialty: 'Teeth Dentist',
        rating: 4.0,
        image: 'assets/images/doctor2.png',
      ),
      FavoriteDoctorData(
        name: 'Dr. Crownover',
        specialty: 'Heart Specialist',
        rating: 4.8,
        image: 'assets/images/doctor3.png',
      ),
    ],
  });

  @override
  Widget build(BuildContext context) {
    if (doctors.isEmpty) {
      return const EmptyFavoritesState();
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 15,
        mainAxisSpacing: 15,
        childAspectRatio: 0.75,
      ),
      itemCount: doctors.length,
      itemBuilder: (context, index) {
        final doctor = doctors[index];
        return _FavoriteDoctorCard(
          name: doctor.name,
          specialty: doctor.specialty,
          rating: doctor.rating,
          image: doctor.image,
        );
      },
    );
  }
}

class _FavoriteDoctorCard extends StatelessWidget {
  final String name;
  final String specialty;
  final double rating;
  final String image;

  const _FavoriteDoctorCard({
    required this.name,
    required this.specialty,
    required this.rating,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, RouteNames.doctorDetails),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Doctor Image
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
              child: Image.asset(
                image,
                width: double.infinity,
                height: 120,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  width: double.infinity,
                  height: 120,
                  color: Colors.grey[300],
                  child: Center(
                    child: Icon(
                      Icons.image_not_supported_outlined,
                      color: Colors.grey[600],
                      size: 40,
                    ),
                  ),
                ),
              ),
            ),
            // Doctor Info
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textDarkGrey,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    specialty,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppColors.successGreen,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      ...List.generate(
                        rating.toInt(),
                        (index) => const Icon(
                          Icons.star,
                          color: AppColors.starColor,
                          size: 12,
                        ),
                      ),
                      ...List.generate(
                        5 - rating.toInt(),
                        (index) => const Icon(
                          Icons.star,
                          color: AppColors.lightBorderGrey,
                          size: 12,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        '$rating',
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textDarkGrey,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class EmptyFavoritesState extends StatelessWidget {
  const EmptyFavoritesState({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.favorite_outline,
            size: 60,
            color: AppColors.lightBorderGrey,
          ),
          const SizedBox(height: 16),
          const Text(
            'No Favorites Yet',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.textDarkGrey,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Add doctors to your favorites to see them here',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13, color: AppColors.secondaryColor),
          ),
        ],
      ),
    );
  }
}

class FavoriteDoctorData {
  final String name;
  final String specialty;
  final double rating;
  final String image;

  const FavoriteDoctorData({
    required this.name,
    required this.specialty,
    required this.rating,
    required this.image,
  });
}
