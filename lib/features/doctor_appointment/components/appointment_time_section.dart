import 'package:doctor_hunt/core/theme/styles/app_colors.dart';
import 'package:flutter/material.dart';

class AppointmentTimeSection extends StatefulWidget {
  final ValueChanged<String> onDateSelected;
  final ValueChanged<String> onTimeSelected;

  const AppointmentTimeSection({
    super.key,
    required this.onDateSelected,
    required this.onTimeSelected,
  });

  @override
  State<AppointmentTimeSection> createState() => _AppointmentTimeSectionState();
}

class _AppointmentTimeSectionState extends State<AppointmentTimeSection> {
  String _selectedTime = '09:00 AM';
  late DateTime _selectedDate;

  @override
  void initState() {
    super.initState();
    _selectedDate = DateTime.now().add(const Duration(days: 1));
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          const Text(
            'Select Date',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppColors.textDarkGrey,
            ),
          ),
          const SizedBox(height: 20),
          _CalendarWidget(
            onDateSelected: (date) {
              setState(() => _selectedDate = date);
              widget.onDateSelected(date.toString());
            },
          ),
          const SizedBox(height: 35),
          const Text(
            'Select Time',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppColors.textDarkGrey,
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 230,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children:
                  ['09:00 AM', '10:00 AM', '11:00 AM', '02:00 PM', '03:00 PM']
                      .map(
                        (time) => _TimeSlot(
                          time: time,
                          isSelected: _selectedTime == time,
                          onTap: () {
                            setState(() => _selectedTime = time);
                            widget.onTimeSelected(time);
                          },
                        ),
                      )
                      .toList(),
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }
}

class _CalendarWidget extends StatelessWidget {
  final ValueChanged<DateTime> onDateSelected;

  const _CalendarWidget({required this.onDateSelected});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: GridView.builder(
        scrollDirection: Axis.horizontal,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
        ),
        itemCount: 14,
        itemBuilder: (context, index) {
          final date = DateTime.now().add(Duration(days: index));
          return _SelectionCircle(
            date: date,
            onTap: () => onDateSelected(date),
          );
        },
      ),
    );
  }
}

class _SelectionCircle extends StatelessWidget {
  final DateTime date;
  final VoidCallback onTap;

  const _SelectionCircle({required this.date, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isToday =
        DateTime.now().day == date.day &&
        DateTime.now().month == date.month &&
        DateTime.now().year == date.year;

    final isTomorrow =
        DateTime.now().add(const Duration(days: 1)).day == date.day &&
        DateTime.now().add(const Duration(days: 1)).month == date.month;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: isToday || isTomorrow ? AppColors.successGreen : Colors.white,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.lightBorderGrey, width: 1.5),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '${date.day}',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: isToday || isTomorrow
                    ? Colors.white
                    : AppColors.textDarkGrey,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              _getMonthDay(date),
              style: TextStyle(
                fontSize: 11,
                color: isToday || isTomorrow
                    ? Colors.white
                    : AppColors.secondaryColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getMonthDay(DateTime date) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return months[date.month - 1];
  }
}

class _TimeSlot extends StatelessWidget {
  final String time;
  final bool isSelected;
  final VoidCallback onTap;

  const _TimeSlot({
    required this.time,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 120,
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.successGreen : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? AppColors.successGreen
                : AppColors.lightBorderGrey,
            width: 2,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              time,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: isSelected ? Colors.white : AppColors.textDarkGrey,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Available',
              style: TextStyle(
                fontSize: 12,
                color: isSelected ? Colors.white : AppColors.secondaryColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
