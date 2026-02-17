import 'package:doctor_hunt/core/router/route_names.dart';
import 'package:flutter/material.dart';

class AddRecordBottomSheet extends StatelessWidget {
  const AddRecordBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
        ),
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 110,
                height: 5,
                decoration: BoxDecoration(
                  color: const Color(0xFFD1D5DB),
                  borderRadius: BorderRadius.circular(2.5),
                ),
              ),
            ),
            const SizedBox(height: 32),
            const Text(
              'Add a record',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w800,
                color: Color(0xFF000000),
              ),
            ),
            const SizedBox(height: 28),
            GestureDetector(
              onTap: () =>
                  Navigator.pushNamed(context, RouteNames.patientDetails),
              child: _buildOption(
                Icons.person_add_outlined,
                'Add Patient Details',
              ),
            ),
            const SizedBox(height: 24),
            _buildOption(Icons.camera_alt_outlined, 'Take a photo'),
            const SizedBox(height: 24),
            _buildOption(Icons.image_outlined, 'Upload from gallery'),
            const SizedBox(height: 24),
            _buildOption(Icons.picture_as_pdf_outlined, 'Upload files'),
          ],
        ),
      ),
    );
  }

  Widget _buildOption(IconData icon, String label) {
    return Row(
      children: [
        Icon(icon, color: const Color(0xFF636E81), size: 24),
        const SizedBox(width: 16),
        Text(
          label,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w500,
            color: Color(0xFF636E81),
          ),
        ),
      ],
    );
  }
}
