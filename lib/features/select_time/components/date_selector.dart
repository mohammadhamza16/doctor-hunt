import 'package:flutter/material.dart';

class DateSelector extends StatelessWidget {
  const DateSelector({
    super.key,
    required this.selectedDate,
    required this.onDateChanged,
  });

  final DateTime selectedDate;
  final Function(DateTime) onDateChanged;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      clipBehavior: Clip.none,
      child: Row(
        children: [
          _DateTab(
            day: "Today, 23 Feb",
            status: "No slots available",
            isSelected: selectedDate.day == 23,
            onTap: () => onDateChanged(DateTime(2026, 2, 23)),
          ),
          const SizedBox(width: 12),
          _DateTab(
            day: "Tomorrow, 24 Feb",
            status: "9 slots available",
            isSelected: selectedDate.day == 24,
            onTap: () => onDateChanged(DateTime(2026, 2, 24)),
          ),
          const SizedBox(width: 12),
          _DateTab(
            day: "Thu, 25 Feb",
            status: "10 slots available",
            isSelected: selectedDate.day == 25,
            onTap: () => onDateChanged(DateTime(2026, 2, 25)),
          ),
        ],
      ),
    );
  }
}

class _DateTab extends StatelessWidget {
  final String day;
  final String status;
  final bool isSelected;
  final VoidCallback onTap;

  const _DateTab({
    required this.day,
    required this.status,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 145,
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF0EBE7F) : Colors.white,
          borderRadius: BorderRadius.circular(4),
          border: Border.all(
            color: isSelected
                ? const Color(0xFF0EBE7F)
                : const Color(0xFFE0E0E0),
            width: 0.8,
          ),
        ),
        child: Column(
          children: [
            Text(
              day,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: isSelected ? Colors.white : const Color(0xFF333333),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              status,
              style: TextStyle(
                fontSize: 9,
                color: isSelected
                    ? Colors.white.withOpacity(0.9)
                    : const Color(0xFF677294),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
