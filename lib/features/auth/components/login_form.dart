import 'package:doctor_hunt/core/constants/assets.dart';
import 'package:doctor_hunt/core/router/route_names.dart';
import 'package:doctor_hunt/core/utils/validator.dart';
import 'package:doctor_hunt/features/auth/components/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  late TextEditingController _emailController;
  late TextEditingController _passwordController;
  bool _rememberMe = false;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleSignIn() {
    // if (_formKey.currentState!.validate()) {
    //   ScaffoldMessenger.of(
    //     context,
    //   ).showSnackBar(const SnackBar(content: Text('Signing in...')));
    //   Navigator.pushNamed(context, RouteNames.home);
    // }
    Navigator.pushNamed(context, RouteNames.home);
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
                title: 'Welcome Back',
                subtitle: 'Sign in to your account',
              ),
              Gap(40.h),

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
              Gap(16.h),

              // Remember Me & Forgot Password
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Checkbox(
                        value: _rememberMe,
                        onChanged: (value) {
                          setState(() {
                            _rememberMe = value ?? false;
                          });
                        },
                      ),
                      Text(
                        'Remember me',
                        style: Theme.of(
                          context,
                        ).textTheme.bodySmall?.copyWith(fontSize: 12.sp),
                      ),
                    ],
                  ),
                  GestureDetector(
                    onTap: () =>
                        Navigator.pushNamed(context, RouteNames.forgotPassword),
                    child: Text(
                      'Forgot Password?',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: 12.sp,
                        color: Theme.of(context).primaryColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              Gap(32.h),

              // Sign In Button
              SizedBox(
                width: double.infinity,
                height: 56.h,
                child: ElevatedButton(
                  onPressed: _handleSignIn,
                  child: Text('Sign In', style: TextStyle(fontSize: 16.sp)),
                ),
              ),
              Gap(20.h),

              // Divider with text
              const DividerWithText(text: 'Or sign in with'),
              Gap(20.h),

              // Social Sign In Buttons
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

              // Sign Up Link
              AuthActionLink(
                text: "Don't have an account? ",
                actionText: 'Sign Up',
                onActionTap: () => Navigator.pop(context),
              ),
              Gap(40.h),
            ],
          ),
        ),
      ),
    );
  }
}
