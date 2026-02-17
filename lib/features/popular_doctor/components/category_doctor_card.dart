import 'package:doctor_hunt/core/theme/styles/app_colors.dart';
import 'package:flutter/material.dart';

class CategoryDoctorCard extends StatelessWidget {
  final String name;
  final String specialty;
  final double rating;
  final int views;
  final bool isFav;

  const CategoryDoctorCard({
    super.key,
    required this.name,
    required this.specialty,
    required this.rating,
    required this.views,
    required this.isFav,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 85,
            height: 85,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: AppColors.lightModeGradient1,
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: const Icon(Icons.person, color: Colors.white, size: 40),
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
                        fontWeight: FontWeight.w700,
                        fontSize: 17,
                        color: AppColors.textDarkGrey,
                      ),
                    ),
                    Icon(
                      isFav ? Icons.favorite : Icons.favorite_border,
                      size: 22,
                      color: isFav
                          ? AppColors.errorColor
                          : AppColors.lightBorderGrey,
                    ),
                  ],
                ),
                Text(
                  specialty,
                  style: const TextStyle(
                    color: AppColors.secondaryColor,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Row(
                      children: List.generate(5, (index) {
                        return Icon(
                          Icons.star,
                          size: 15,
                          color: index < rating.floor()
                              ? AppColors.starColor
                              : AppColors.lightBorderGrey,
                        );
                      }),
                    ),
                    const SizedBox(width: 8),
                    if (rating > 0) ...[
                      Text(
                        '$rating',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textDarkGrey,
                        ),
                      ),
                      Text(
                        ' ($views views)',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.secondaryColor,
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
