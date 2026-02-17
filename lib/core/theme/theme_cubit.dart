import 'package:doctor_hunt/core/theme/theme_data/app_dark_theme.dart';
import 'package:doctor_hunt/core/theme/theme_data/app_light_theme.dart';
import 'package:flutter/material.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';

enum ThemeMode { light, dark }

class ThemeCubit extends HydratedCubit<ThemeMode> {
  ThemeCubit() : super(ThemeMode.light);

  void toggleTheme() {
    emit(state == ThemeMode.light ? ThemeMode.dark : ThemeMode.light);
  }

  void setTheme(ThemeMode mode) {
    emit(mode);
  }

  ThemeData get currentTheme {
    return state == ThemeMode.light
        ? AppLightTheme.lightTheme
        : AppDarkTheme.darkTheme;
  }

  @override
  ThemeMode? fromJson(Map<String, dynamic> json) {
    final mode = json['themeMode'] as String?;
    if (mode == 'dark') return ThemeMode.dark;
    return ThemeMode.light; // Default fallback
  }

  @override
  Map<String, dynamic>? toJson(ThemeMode state) {
    return {'themeMode': state == ThemeMode.dark ? 'dark' : 'light'};
  }
}
