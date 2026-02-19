import 'package:doctor_hunt/core/di/injection_container.dart' as di;
import 'package:doctor_hunt/core/router/app_router.dart';
import 'package:doctor_hunt/core/theme/theme_cubit.dart';
import 'package:doctor_hunt/core/theme/presentation/cubit/theme_state.dart';
import 'package:doctor_hunt/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:doctor_hunt/core/theme/theme_data/app_dark_theme.dart';
import 'package:doctor_hunt/core/theme/theme_data/app_light_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive
  await Hive.initFlutter();
  await Hive.openBox('appBox');

  // Initialize dependency injection
  await di.init();

  runApp(const DoctorHunt());
}

class DoctorHunt extends StatelessWidget {
  const DoctorHunt({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ThemeCubit>(create: (context) => di.sl<ThemeCubit>()),
        BlocProvider<AuthCubit>(
          create: (context) => di.sl<AuthCubit>()..checkAuthStatus(),
        ),
      ],
      child: BlocBuilder<ThemeCubit, ThemeState>(
        builder: (context, themeState) {
          return ScreenUtilInit(
            designSize: const Size(375, 812),
            minTextAdapt: true,
            splitScreenMode: true,
            builder: (context, child) => MaterialApp(
              theme: AppLightTheme.lightTheme,
              darkTheme: AppDarkTheme.darkTheme,
              themeMode: themeState is ThemeDark
                  ? ThemeMode.dark
                  : ThemeMode.light,
              debugShowCheckedModeBanner: false,
              title: 'Doctor Hunt',
              onGenerateRoute: (settings) => AppRouter.onGenerateRoute(
                settings,
                isDarkMode: themeState is ThemeDark,
                onThemeChanged: (isDark) {
                  if (isDark) {
                    context.read<ThemeCubit>().setDarkTheme();
                  } else {
                    context.read<ThemeCubit>().setLightTheme();
                  }
                },
              ),
              initialRoute: '/',
            ),
          );
        },
      ),
    );
  }
}
