import 'package:doctor_hunt/core/router/route_names.dart';
import 'package:doctor_hunt/features/splash/components/index.dart';
import 'package:flutter/material.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();
    _goNext();
  }

  void _goNext() async {
    await Future.delayed(const Duration(seconds: 3));
    if (!mounted) return; // ← safety check
    Navigator.pushReplacementNamed(context, RouteNames.onboarding);
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: SplashContent());
  }
}
