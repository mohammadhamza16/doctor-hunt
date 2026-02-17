import 'package:flutter/material.dart';

class MedicalIllustration extends StatelessWidget {
  const MedicalIllustration({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 230,
      height: 230,
      decoration: const BoxDecoration(
        color: Color(0xFFC9D8D5),
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 86,
              height: 112,
              decoration: BoxDecoration(
                color: const Color(0xFFD99E69),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            Positioned(
              top: 52,
              child: Container(
                width: 72,
                height: 100,
                decoration: BoxDecoration(
                  color: const Color(0xFFB0BEC5),
                  borderRadius: BorderRadius.circular(2),
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 12),
                    const Icon(
                      Icons.add_circle,
                      color: Color(0xFF0D9488),
                      size: 30,
                    ),
                    const SizedBox(height: 12),
                    _line(45),
                    _line(45),
                    _line(28),
                  ],
                ),
              ),
            ),
            Positioned(
              top: 48,
              child: Container(
                width: 42,
                height: 12,
                decoration: BoxDecoration(
                  color: const Color(0xFF4C8CA8),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            Positioned(
              right: 58,
              top: 60,
              child: Container(
                width: 12,
                height: 80,
                decoration: BoxDecoration(
                  color: const Color(0xFF3B82A4),
                  borderRadius: BorderRadius.circular(2),
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 4),
                    Container(
                      width: 8,
                      height: 2,
                      color: const Color(0xFF1E3A4C),
                    ),
                    const Spacer(),
                    Container(
                      width: 12,
                      height: 8,
                      color: const Color(0xFF1E3A4C),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _line(double width) {
    return Container(
      width: width,
      height: 3,
      margin: const EdgeInsets.only(bottom: 6),
      decoration: BoxDecoration(
        color: const Color(0xFF1E3A4C).withOpacity(0.3),
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }
}
