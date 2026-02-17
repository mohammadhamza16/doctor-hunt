import 'package:doctor_hunt/core/router/app_router.dart';
import 'package:doctor_hunt/core/theme/theme_data/app_dark_theme.dart';
import 'package:doctor_hunt/core/theme/theme_data/app_light_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const DoctorHunt());
}

class DoctorHunt extends StatefulWidget {
  const DoctorHunt({super.key});

  @override
  State<DoctorHunt> createState() => _DoctorHuntState();
}

class _DoctorHuntState extends State<DoctorHunt> {
  bool _isDarkMode = false;

  void _toggleTheme(bool isDark) {
    setState(() {
      _isDarkMode = isDark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) => MaterialApp(
        theme: AppLightTheme.lightTheme,
        darkTheme: AppDarkTheme.darkTheme,
        themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
        debugShowCheckedModeBanner: false,
        title: 'Doctor Hunt',
        onGenerateRoute: (settings) => AppRouter.onGenerateRoute(
          settings,
          isDarkMode: _isDarkMode,
          onThemeChanged: _toggleTheme,
        ),
        initialRoute: '/',
      ),
    );
  }
}
