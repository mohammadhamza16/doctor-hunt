import 'package:flutter/material.dart';

class HelpOptionTile extends StatelessWidget {
  final String title;

  const HelpOptionTile({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w400,
                color: Color(0xFF8B98B1),
                letterSpacing: 0.2,
              ),
            ),
          ),
          const Icon(
            Icons.arrow_forward_ios,
            size: 18,
            color: Color(0xFFBDC5D1),
          ),
        ],
      ),
    );
  }
}
