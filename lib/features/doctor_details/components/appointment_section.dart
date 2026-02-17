import 'package:doctor_hunt/core/theme/styles/app_colors.dart';
import 'package:flutter/material.dart';

class AppointmentSection extends StatelessWidget {
  final List<_ServiceItemData> services;

  const AppointmentSection({
    super.key,
    this.services = const [
      _ServiceItemData(
        number: 1,
        text: 'Patient care should be the number one priority.',
      ),
      _ServiceItemData(
        number: 2,
        text: 'If you run your practiceyou know how frustrating.',
      ),
      _ServiceItemData(
        number: 3,
        text: 'That\'s why some of appointment reminder system.',
      ),
    ],
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Services',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: AppColors.textDarkGrey,
          ),
        ),
        const SizedBox(height: 20),
        ...services.map(
          (service) => _ServiceItem(number: service.number, text: service.text),
        ),
        const SizedBox(height: 30),
        const _MapPreview(),
        const SizedBox(height: 20),
      ],
    );
  }
}

class _ServiceItem extends StatelessWidget {
  final int number;
  final String text;

  const _ServiceItem({required this.number, required this.text});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '$number. ',
                style: const TextStyle(
                  color: AppColors.successGreen,
                  fontWeight: FontWeight.w800,
                  fontSize: 18,
                ),
              ),
              Expanded(
                child: Text(
                  text,
                  style: const TextStyle(
                    color: AppColors.lightGreyColor,
                    fontSize: 16,
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
        ),
        const Divider(
          color: AppColors.lightBorderGrey,
          thickness: 1.5,
          height: 1,
        ),
      ],
    );
  }
}

class _MapPreview extends StatelessWidget {
  const _MapPreview();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 250,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 20,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: Stack(
          children: [
            Image.asset(
              'assets/map_preview.png',
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                color: Colors.grey[300],
                child: Center(
                  child: Icon(
                    Icons.map_outlined,
                    color: Colors.grey[600],
                    size: 40,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ServiceItemData {
  final int number;
  final String text;

  const _ServiceItemData({required this.number, required this.text});
}
