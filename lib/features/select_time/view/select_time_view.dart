import 'package:doctor_hunt/core/router/route_names.dart';
import 'package:doctor_hunt/core/theme/styles/app_colors.dart';
import 'package:doctor_hunt/features/select_time/components/index.dart';
import 'package:flutter/material.dart';

class SelectTimeView extends StatefulWidget {
  const SelectTimeView({super.key});

  @override
  State<SelectTimeView> createState() => _SelectTimeViewState();
}

class _SelectTimeViewState extends State<SelectTimeView> {
  DateTime selectedDate = DateTime(2026, 2, 23);
  String? selectedSlot;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.whiteColor, AppColors.lightModeGradient2],
            stops: const [0.6, 1.0],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SelectTimeHeader(),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      const SizedBox(height: 10),
                      const DoctorProfileCard(),
                      const SizedBox(height: 30),
                      DateSelector(
                        selectedDate: selectedDate,
                        onDateChanged: (date) =>
                            setState(() => selectedDate = date),
                      ),
                      const SizedBox(height: 35),
                      _buildSlotContent(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSlotContent() {
    bool isToday = selectedDate.day == 23;

    return Column(
      children: [
        Text(
          isToday
              ? "Today, 23 Feb"
              : "Today, 23 Feb", // Visual matches 'Today' header in both screens of design
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: AppColors.textDarkGrey,
          ),
        ),
        const SizedBox(height: 25),
        if (isToday) ...[
          const Text(
            "No slots available",
            style: TextStyle(color: AppColors.secondaryColor, fontSize: 14),
          ),
          const SizedBox(height: 35),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: () =>
                  setState(() => selectedDate = DateTime(2026, 2, 24)),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.successGreen,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
                elevation: 0,
              ),
              child: const Text(
                "Next availability on wed, 24 Feb",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 20),
            child: Text(
              "OR",
              style: TextStyle(color: AppColors.secondaryColor, fontSize: 14),
            ),
          ),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: AppColors.successGreen),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              child: const Text(
                "Contact Clinic",
                style: TextStyle(
                  color: AppColors.successGreen,
                  fontSize: 15,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ),
        ] else ...[
          _buildTimeCategory("Afternoon 7 slots", [
            "1:00 PM",
            "1:30 PM",
            "2:00 PM",
            "2:30 PM",
            "3:00 PM",
            "3:30 PM",
            "4:00 PM",
          ], "2:00 PM"),
          const SizedBox(height: 30),
          _buildTimeCategory("Evening 5 slots", [
            "5:00 PM",
            "5:30 PM",
            "6:00 PM",
            "6:30 PM",
            "7:00 PM",
          ], "5:30 PM"),
          const SizedBox(height: 35),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pushReplacementNamed(context, RouteNames.home);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0EBE7F),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
                elevation: 0,
              ),
              child: const Text(
                "Confirm Appointment",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ],
    );
  }

  Widget _buildTimeCategory(
    String title,
    List<String> times,
    String highlighted,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: AppColors.textDarkGrey,
          ),
        ),
        const SizedBox(height: 20),
        Wrap(
          spacing: 12,
          runSpacing: 15,
          children: times.map((time) {
            bool isHighlighted = time == highlighted;
            return Container(
              width: (MediaQuery.of(context).size.width - 76) / 4,
              height: 38,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isHighlighted
                    ? AppColors.successGreen
                    : AppColors.lightModeGradient2,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                time,
                style: TextStyle(
                  color: isHighlighted ? Colors.white : AppColors.successGreen,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

class DoctorProfileCard extends StatelessWidget {
  const DoctorProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 15,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: Image.asset(
              'assets/doctor.png',
              width: 80,
              height: 80,
              fit: BoxFit.cover,
              errorBuilder: (c, e, s) => Container(
                width: 80,
                height: 80,
                color: Colors.grey[300],
                child: Center(
                  child: Icon(Icons.person, color: Colors.grey[600], size: 30),
                ),
              ),
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Dr. Shruti Kedia',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textDarkGrey,
                      ),
                    ),
                    const Icon(
                      Icons.favorite,
                      color: AppColors.errorColor,
                      size: 18,
                    ),
                  ],
                ),
                const Text(
                  'Upasana Dental Clinic, salt lake',
                  style: TextStyle(
                    fontSize: 11,
                    color: AppColors.secondaryColor,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: List.generate(5, (index) {
                    return Icon(
                      Icons.star,
                      size: 13,
                      color: index < 4
                          ? AppColors.starColor
                          : AppColors.lightBorderGrey,
                    );
                  }),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
