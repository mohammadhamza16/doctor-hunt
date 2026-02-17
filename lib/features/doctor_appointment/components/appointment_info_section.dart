import 'package:doctor_hunt/core/theme/styles/app_colors.dart';
import 'package:flutter/material.dart';

class AppointmentInfoSection extends StatefulWidget {
  final ValueChanged<String> onPatientNameChanged;
  final ValueChanged<String> onContactChanged;
  final ValueChanged<String> onPatientTypeChanged;

  const AppointmentInfoSection({
    super.key,
    required this.onPatientNameChanged,
    required this.onContactChanged,
    required this.onPatientTypeChanged,
  });

  @override
  State<AppointmentInfoSection> createState() => _AppointmentInfoSectionState();
}

class _AppointmentInfoSectionState extends State<AppointmentInfoSection> {
  late String _selectedPatient;
  late TextEditingController _nameController;
  late TextEditingController _contactController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _contactController = TextEditingController();
    _selectedPatient = 'Self';
  }

  @override
  void dispose() {
    _nameController.dispose();
    _contactController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          const Text(
            'Appointment For',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppColors.textDarkGrey,
            ),
          ),
          const SizedBox(height: 16),
          _CustomTextField(
            controller: _nameController,
            hint: 'Patient Name',
            onChanged: widget.onPatientNameChanged,
          ),
          const SizedBox(height: 12),
          _CustomTextField(
            controller: _contactController,
            hint: 'Contact Number',
            onChanged: widget.onContactChanged,
          ),
          const SizedBox(height: 35),
          const Text(
            'Who is this patient?',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppColors.textDarkGrey,
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 130,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _PatientSelector(label: 'Add', isAdd: true, onTap: () {}),
                _PatientSelector(
                  label: 'Self',
                  isAdd: false,
                  onTap: () {
                    setState(() => _selectedPatient = 'Self');
                    widget.onPatientTypeChanged('Self');
                  },
                ),
                _PatientSelector(
                  label: 'Family',
                  isAdd: false,
                  onTap: () {
                    setState(() => _selectedPatient = 'Family');
                    widget.onPatientTypeChanged('Family');
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final ValueChanged<String> onChanged;

  const _CustomTextField({
    required this.controller,
    required this.hint,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}

class _PatientSelector extends StatelessWidget {
  final String label;
  final bool isAdd;
  final VoidCallback onTap;

  const _PatientSelector({
    required this.label,
    required this.isAdd,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 110,
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.lightBorderGrey, width: 2),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isAdd ? Icons.add : Icons.person,
              color: AppColors.successGreen,
              size: 32,
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.textDarkGrey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
