import 'package:doctor_hunt/core/constants/assets.dart';
import 'package:doctor_hunt/core/router/route_names.dart';
import 'package:doctor_hunt/core/utils/validator.dart';
import 'package:doctor_hunt/features/auth/components/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class RegisterForm extends StatefulWidget {
  const RegisterForm({super.key});

  @override
  State<RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends State<RegisterForm> {
  late TextEditingController _fullNameController;
  late TextEditingController _emailController;
  late TextEditingController _passwordController;
  late TextEditingController _confirmPasswordController;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _agreeToTerms = false;

  @override
  void initState() {
    super.initState();
    _fullNameController = TextEditingController();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _confirmPasswordController = TextEditingController();
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _handleSignUp() {
    if (_formKey.currentState!.validate()) {
      if (!_agreeToTerms) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please agree to Terms & Conditions')),
        );
        return;
      }
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Creating account...')));
      Navigator.pushNamed(context, RouteNames.home);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 26.w),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Gap(40.h),
              // Header Section
              const AuthHeader(
                title: 'Create Account',
                subtitle: 'Sign up to get started',
              ),
              Gap(40.h),

              // Full Name Field
              AuthTextFormField(
                controller: _fullNameController,
                label: 'Full Name',
                hintText: 'Enter your full name',
                prefixIcon: Icons.person,
                validator: (value) =>
                    value?.isEmpty ?? true ? 'Required' : null,
              ),
              Gap(20.h),

              // Email Field
              AuthTextFormField(
                controller: _emailController,
                label: 'Email',
                hintText: 'Enter your email',
                prefixIcon: Icons.email,
                keyboardType: TextInputType.emailAddress,
                validator: Validator.validateEmail,
              ),
              Gap(20.h),

              // Password Field
              AuthTextFormField(
                controller: _passwordController,
                label: 'Password',
                hintText: 'Enter your password',
                prefixIcon: Icons.lock,
                isPasswordField: true,
                validator: Validator.validatePassword,
              ),
              Gap(20.h),

              // Confirm Password Field
              AuthTextFormField(
                controller: _confirmPasswordController,
                label: 'Confirm Password',
                hintText: 'Confirm your password',
                prefixIcon: Icons.lock,
                isPasswordField: true,
                validator: (value) {
                  if (value != _passwordController.text) {
                    return 'Passwords do not match';
                  }
                  return null;
                },
              ),
              Gap(20.h),

              // Terms Checkbox
              TermsCheckbox(
                value: _agreeToTerms,
                onChanged: (value) {
                  setState(() {
                    _agreeToTerms = value;
                  });
                },
              ),
              Gap(32.h),

              // Sign Up Button
              SizedBox(
                width: double.infinity,
                height: 56.h,
                child: ElevatedButton(
                  onPressed: _handleSignUp,
                  child: Text('Sign Up', style: TextStyle(fontSize: 16.sp)),
                ),
              ),
              Gap(20.h),

              // Divider with text
              const DividerWithText(text: 'Or sign up with'),
              Gap(20.h),

              // Social Sign Up Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SocialAuthButton(
                    icon: Assets.svgGoogle,
                    label: 'Google',
                    onPressed: () {},
                  ),
                  Gap(16.w),
                  Gap(16.w),
                  SocialAuthButton(
                    icon: Assets.svgFacebook,
                    label: 'Facebook',
                    onPressed: () {},
                  ),
                ],
              ),
              Gap(40.h),

              // Sign In Link
              AuthActionLink(
                text: 'Already have an account? ',
                actionText: 'Sign In',
                onActionTap: () =>
                    Navigator.pushNamed(context, RouteNames.login),
              ),
              Gap(40.h),
            ],
          ),
        ),
      ),
    );
  }
}
