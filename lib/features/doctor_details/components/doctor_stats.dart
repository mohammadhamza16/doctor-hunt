import 'package:doctor_hunt/core/theme/styles/app_colors.dart';
import 'package:flutter/material.dart';

class DoctorStats extends StatelessWidget {
  final String running;
  final String ongoing;
  final String patients;

  const DoctorStats({
    super.key,
    this.running = '100',
    this.ongoing = '500',
    this.patients = '700',
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _StatCard(value: running, label: 'Running'),
        ),
        const SizedBox(width: 15),
        Expanded(
          child: _StatCard(value: ongoing, label: 'Ongoing'),
        ),
        const SizedBox(width: 15),
        Expanded(
          child: _StatCard(value: patients, label: 'Patient'),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String value;
  final String label;

  const _StatCard({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 18),
      decoration: BoxDecoration(
        color: AppColors.lightModeGradient1,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: AppColors.textDarkGrey,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 15,
              color: AppColors.lightGreyColor,
            ),
          ),
        ],
      ),
    );
  }
}
