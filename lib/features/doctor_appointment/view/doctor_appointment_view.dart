import 'package:doctor_hunt/core/theme/styles/app_colors.dart';
import 'package:doctor_hunt/core/theme/styles/app_text_style.dart';
import 'package:doctor_hunt/features/doctor_appointment/components/index.dart';
import 'package:flutter/material.dart';

class DoctorAppointmentView extends StatefulWidget {
  const DoctorAppointmentView({super.key});

  @override
  State<DoctorAppointmentView> createState() => _DoctorAppointmentViewState();
}

class _DoctorAppointmentViewState extends State<DoctorAppointmentView> {
  final PageController _controller = PageController();
  int _currentIndex = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGreyColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leadingWidth: 70,
        leading: Padding(
          padding: const EdgeInsets.only(left: 20, top: 8, bottom: 8),
          child: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Icon(
                Icons.chevron_left,
                color: AppColors.secondaryColor,
              ),
            ),
          ),
        ),
        title: Text(
          'Appointment',
          style: AppTextStyle.heading4.copyWith(color: AppColors.textDarkGrey),
        ),
      ),
      body: PageView(
        controller: _controller,
        onPageChanged: (index) => setState(() => _currentIndex = index),
        children: [
          // Step 1: Patient Info
          SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                const AppointmentHeader(),
                const SizedBox(height: 35),
                AppointmentInfoSection(
                  onPatientNameChanged: (name) {},
                  onContactChanged: (contact) {},
                  onPatientTypeChanged: (type) {},
                ),
              ],
            ),
          ),
          // Step 2: Date & Time
          AppointmentTimeSection(
            onDateSelected: (date) {},
            onTimeSelected: (time) {},
          ),
        ],
      ),
      bottomSheet: _currentIndex == 0
          ? Container(
              color: Colors.white,
              padding: const EdgeInsets.all(20),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () => _controller.nextPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.successGreen,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Next',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            )
          : const AppointmentButton(),
    );
  }
}
