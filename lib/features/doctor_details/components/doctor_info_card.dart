import 'package:doctor_hunt/core/router/route_names.dart';
import 'package:doctor_hunt/core/theme/styles/app_colors.dart';
import 'package:flutter/material.dart';

class DoctorInfoCard extends StatelessWidget {
  final String name;
  final String specialty;
  final double rating;
  final double hourlyRate;
  final bool isFavorite;

  const DoctorInfoCard({
    super.key,
    this.name = 'Dr. Pediatrician',
    this.specialty = 'Specialist Cardiologist',
    this.rating = 4.0,
    this.hourlyRate = 28.0,
    this.isFavorite = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 25,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  'assets/doctor_image.png',
                  width: 95,
                  height: 95,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    width: 95,
                    height: 95,
                    color: AppColors.lightBorderGrey,
                    child: const Icon(
                      Icons.person,
                      color: Colors.white,
                      size: 40,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          name,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: AppColors.textDarkGrey,
                          ),
                        ),
                        Icon(
                          isFavorite ? Icons.favorite : Icons.favorite_border,
                          color: AppColors.errorColor,
                          size: 24,
                        ),
                      ],
                    ),
                    Text(
                      specialty,
                      style: const TextStyle(
                        fontSize: 16,
                        color: AppColors.lightGreyColor,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        ...List.generate(
                          rating.toInt(),
                          (index) => const Padding(
                            padding: EdgeInsets.only(right: 2.0),
                            child: Icon(
                              Icons.star,
                              color: AppColors.starColor,
                              size: 18,
                            ),
                          ),
                        ),
                        ...List.generate(
                          5 - rating.toInt(),
                          (index) => const Padding(
                            padding: EdgeInsets.only(right: 2.0),
                            child: Icon(
                              Icons.star,
                              color: AppColors.lightBorderGrey,
                              size: 18,
                            ),
                          ),
                        ),
                        const Spacer(),
                        Text(
                          '\$',
                          style: const TextStyle(
                            color: AppColors.successGreen,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        Text(
                          ' $hourlyRate/hr',
                          style: const TextStyle(
                            color: AppColors.lightGreyColor,
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: TextButton(
              onPressed: () =>
                  Navigator.pushNamed(context, RouteNames.doctorAppointment),
              style: TextButton.styleFrom(
                backgroundColor: AppColors.successGreen,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'Book Now',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
