import 'package:doctor_hunt/core/theme/styles/app_colors.dart';
import 'package:doctor_hunt/features/fav_doctor/components/index.dart';
import 'package:flutter/material.dart';

class FavouriteDoctorsView extends StatelessWidget {
  const FavouriteDoctorsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: Stack(
        children: [
          // Background Gradient Overlay
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 300,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppColors.lightModeGradient2.withOpacity(0.6),
                    AppColors.whiteColor,
                  ],
                ),
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                const FavoritesHeader(),
                FavoriteSearchBar(onSearch: (String value) {}),
                const Expanded(
                  child: SingleChildScrollView(
                    physics: BouncingScrollPhysics(),
                    child: Column(
                      children: [
                        SizedBox(height: 20),
                        FavoriteDoctorList(),
                        SizedBox(height: 100),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          _buildCustomBottomNav(),
        ],
      ),
    );
  }

  Widget _buildCustomBottomNav() {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        height: 85,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(25),
            topRight: Radius.circular(25),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 20,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            const Icon(
              Icons.home_outlined,
              color: AppColors.secondaryColor,
              size: 28,
            ),
            Container(
              height: 50,
              width: 50,
              decoration: const BoxDecoration(
                color: AppColors.successGreen,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.favorite, color: Colors.white, size: 24),
            ),
            const Icon(
              Icons.menu_book_outlined,
              color: AppColors.secondaryColor,
              size: 28,
            ),
            const Icon(
              Icons.chat_bubble_outline,
              color: AppColors.secondaryColor,
              size: 26,
            ),
          ],
        ),
      ),
    );
  }
}
