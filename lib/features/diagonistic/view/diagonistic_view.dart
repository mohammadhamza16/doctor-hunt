import 'package:doctor_hunt/core/theme/styles/app_colors.dart';
import 'package:doctor_hunt/features/diagonistic/components/index.dart';
import 'package:flutter/material.dart';

class DiagnosticsView extends StatelessWidget {
  const DiagnosticsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        leadingWidth: 56,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16),
          child: Container(
            margin: const EdgeInsets.symmetric(vertical: 8),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.lightBorderGrey, width: 1),
            ),
            child: const Icon(
              Icons.chevron_left,
              color: AppColors.textDarkGrey,
              size: 24,
            ),
          ),
        ),
        title: const Text(
          'Diagonstics Tests',
          style: TextStyle(
            color: AppColors.textDarkGrey,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            const Text(
              'Get Full body health checkups\nfrom the comfort of your home.',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w800,
                color: AppColors.textDarkGrey,
                height: 1.25,
                letterSpacing: -0.5,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Upto 45% off + get 10% healthcash back',
              style: TextStyle(
                fontSize: 14,
                color: AppColors.successGreen,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 32),
            Row(
              children: [
                const Expanded(
                  child: FeatureTile(
                    title: 'Free home\nSample pickup',
                    icon: Icons.home_filled,
                    iconBgColor: AppColors.iconBlueColor,
                  ),
                ),
                const SizedBox(width: 16),
                const Expanded(
                  child: FeatureTile(
                    title: 'Practo\nasociate labs',
                    icon: Icons.person,
                    iconBgColor: AppColors.iconRedColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                const Expanded(
                  child: FeatureTile(
                    title: 'E-Reports in\n24-72 hours',
                    icon: Icons.description_outlined,
                    iconBgColor: AppColors.iconOrangeColor,
                  ),
                ),
                const SizedBox(width: 16),
                const Expanded(
                  child: FeatureTile(
                    title: 'Free follow-up\nwith a doctor',
                    icon: Icons.biotech_outlined,
                    iconBgColor: AppColors.successGreen,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 36),
            const Text(
              'Recommend for you',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: AppColors.textDarkGrey,
              ),
            ),
            const SizedBox(height: 20),
            const CheckupCard(
              title: 'Advanced Young Indian Health Checkup',
              subtitle: 'Ideal for individuals aged 21-40 years',
              testCount: 69,
              originalPrice: 358,
              discountedPrice: 330,
              imageAsset: 'assets/image1.png',
            ),
            const CheckupCard(
              title: 'Working Women\'s Health Checkup',
              subtitle: 'Ideal for individuals aged 21-40 years',
              testCount: 119,
              originalPrice: 387,
              discountedPrice: 345,
              imageAsset: 'assets/image2.png',
            ),
            const CheckupCard(
              title: 'Active Professional Health Checkup',
              subtitle: 'Ideal for individuals aged 21-40 years',
              testCount: 100,
              originalPrice: 457,
              discountedPrice: 411,
              imageAsset: 'assets/image3.png',
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
