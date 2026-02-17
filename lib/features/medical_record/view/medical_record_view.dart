import 'package:doctor_hunt/core/theme/styles/app_colors.dart';
import 'package:doctor_hunt/features/medical_record/components/index.dart';
import 'package:flutter/material.dart';

class MedicalRecordsView extends StatelessWidget {
  const MedicalRecordsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.lightModeGradient1,
              AppColors.whiteColor,
              AppColors.lightModeGradient2,
            ],
            stops: const [0.0, 0.5, 1.0],
          ),
        ),
        child: Stack(
          children: [
            SafeArea(
              child: Column(
                children: [
                  const MedicalRecordsHeader(),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 40.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const MedicalIllustration(),
                          const SizedBox(height: 50),
                          const Text(
                            'Add a medical record.',
                            style: TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF1A1C1E),
                            ),
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'A detailed health history helps a doctor diagnose you btter.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w400,
                              color: Color(0xFF6B7280),
                              height: 1.4,
                            ),
                          ),
                          const SizedBox(height: 40),
                          _buildBaseButton(),
                          const SizedBox(height: 100),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(color: Colors.black.withOpacity(0.4)),
            const AddRecordBottomSheet(),
          ],
        ),
      ),
    );
  }

  Widget _buildBaseButton() {
    return Container(
      width: double.infinity,
      height: 56,
      decoration: BoxDecoration(
        color: const Color(0xFF0D9488),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Center(
        child: Text(
          'Add a record',
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
