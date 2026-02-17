import 'package:doctor_hunt/core/router/route_names.dart';
import 'package:doctor_hunt/features/auth/components/auth_action_link.dart';

import 'package:doctor_hunt/features/auth/components/auth_header.dart';
import 'package:doctor_hunt/features/auth/components/auth_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class ForgotPasswordView extends StatefulWidget {
  const ForgotPasswordView({super.key});

  @override
  State<ForgotPasswordView> createState() => _ForgotPasswordViewState();
}

class _ForgotPasswordViewState extends State<ForgotPasswordView> {
  final TextEditingController _emailController = TextEditingController();
  final List<TextEditingController> _otpControllers = List.generate(
    6,
    (_) => TextEditingController(),
  );
  int _currentStep = 0; // 0: Email, 1: OTP
  int _resendTimer = 0;

  @override
  void dispose() {
    _emailController.dispose();
    for (var controller in _otpControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  Future<void> _startTimer() async {
    for (int i = 60; i > 0; i--) {
      await Future.delayed(const Duration(seconds: 1));
      if (mounted) {
        setState(() {
          _resendTimer = i;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.transparent,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 26.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Gap(20.h),
                // Header Section
                AuthHeader(
                  title: 'Forgot Password?',
                  subtitle:
                      'Enter your email address to receive an OTP to reset your password.',
                ),
                Gap(40.h),

                if (_currentStep == 0) ...[
                  // Step 1: Email Entry
                  AuthTextFormField(
                    controller: _emailController,
                    label: 'Email',
                    hintText: 'Enter your email',
                    prefixIcon: Icons.email,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  Gap(40.h),
                  SizedBox(
                    width: double.infinity,
                    height: 56.h,
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _currentStep = 1;
                          _startTimer();
                        });
                      },
                      child: Text(
                        'Send OTP',
                        style: TextStyle(fontSize: 16.sp),
                      ),
                    ),
                  ),
                ] else ...[
                  // Step 2: OTP Verification
                  Text(
                    'Enter OTP',
                    style: Theme.of(
                      context,
                    ).textTheme.labelLarge?.copyWith(fontSize: 14.sp),
                  ),
                  Gap(8.h),
                  Text(
                    'We sent a code to ${_emailController.text}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 12.sp,
                      color: Colors.grey,
                    ),
                  ),
                  Gap(24.h),
                  // OTP Input Fields
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: List.generate(
                      6,
                      (index) => SizedBox(
                        width: 50.w,
                        height: 50.h,
                        child: TextField(
                          controller: _otpControllers[index],
                          keyboardType: TextInputType.number,
                          textAlign: TextAlign.center,
                          maxLength: 1,
                          decoration: InputDecoration(
                            counterText: '',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            contentPadding: EdgeInsets.zero,
                          ),
                          onChanged: (value) {
                            if (value.isNotEmpty && index < 5) {
                              FocusScope.of(context).nextFocus();
                            }
                          },
                        ),
                      ),
                    ),
                  ),
                  Gap(32.h),
                  SizedBox(
                    width: double.infinity,
                    height: 56.h,
                    child: ElevatedButton(
                      onPressed: () {
                        // Handle OTP verification
                        Navigator.pushNamedAndRemoveUntil(
                          context,
                          RouteNames.login,
                          (route) => false,
                        );
                      },
                      child: Text(
                        'Verify OTP',
                        style: TextStyle(fontSize: 16.sp),
                      ),
                    ),
                  ),
                  Gap(20.h),
                  Center(
                    child: _resendTimer > 0
                        ? Text(
                            'Resend OTP in $_resendTimer seconds',
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(fontSize: 12.sp, color: Colors.grey),
                          )
                        : GestureDetector(
                            onTap: () => _startTimer(),
                            child: Text(
                              'Resend OTP',
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(
                                    fontSize: 12.sp,
                                    color: Theme.of(context).primaryColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                          ),
                  ),
                ],

                Gap(40.h),
                // Back to Login Link
                AuthActionLink(
                  text: 'Remember password? ',
                  actionText: 'Sign In',
                  onActionTap: () => Navigator.pop(context),
                ),
                Gap(40.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
