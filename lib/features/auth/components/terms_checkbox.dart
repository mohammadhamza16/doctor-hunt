import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Terms and conditions checkbox
class TermsCheckbox extends StatefulWidget {
  final ValueChanged<bool> onChanged;
  final bool initialValue;

  const TermsCheckbox({
    super.key,
    required this.onChanged,
    this.initialValue = false,
    required bool value,
  });

  @override
  State<TermsCheckbox> createState() => _TermsCheckboxState();
}

class _TermsCheckboxState extends State<TermsCheckbox> {
  late bool _value;

  @override
  void initState() {
    super.initState();
    _value = widget.initialValue;
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Checkbox(
          value: _value,
          onChanged: (value) {
            setState(() {
              _value = value ?? false;
            });
            widget.onChanged(_value);
          },
        ),
        Expanded(
          child: Text(
            'I agree to the Terms and Conditions',
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(fontSize: 12.sp),
          ),
        ),
      ],
    );
  }
}
