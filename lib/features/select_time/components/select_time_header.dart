import 'package:doctor_hunt/core/theme/styles/app_colors.dart';
import 'package:doctor_hunt/core/theme/styles/app_text_style.dart';
import 'package:flutter/material.dart';

class SelectTimeHeader extends StatelessWidget {
  const SelectTimeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      child: Row(
        children: [
          Container(
            height: 35,
            width: 35,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: IconButton(
              padding: EdgeInsets.zero,
              icon: const Icon(
                Icons.arrow_back_ios_new,
                size: 16,
                color: AppColors.secondaryColor,
              ),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          const SizedBox(width: 20),
          Text(
            'Select Time',
            style: AppTextStyle.heading4.copyWith(
              color: AppColors.textDarkGrey,
            ),
          ),
        ],
      ),
    );
  }
}
