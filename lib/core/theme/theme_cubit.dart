import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'presentation/cubit/theme_state.dart';

class ThemeCubit extends HydratedCubit<ThemeState> {
  final SharedPreferences sharedPreferences;
  static const String _themeKey = 'theme_mode';

  ThemeCubit(this.sharedPreferences) : super(const ThemeLight()) {
    _loadTheme();
  }

  void _loadTheme() {
    final isDark = sharedPreferences.getBool(_themeKey) ?? false;
    emit(isDark ? const ThemeDark() : const ThemeLight());
  }

  void toggleTheme() {
    final newState = state is ThemeLight
        ? const ThemeDark()
        : const ThemeLight();
    sharedPreferences.setBool(_themeKey, newState is ThemeDark);
    emit(newState);
  }

  void setLightTheme() {
    sharedPreferences.setBool(_themeKey, false);
    emit(const ThemeLight());
  }

  void setDarkTheme() {
    sharedPreferences.setBool(_themeKey, true);
    emit(const ThemeDark());
  }

  bool get isDarkMode => state is ThemeDark;

  @override
  ThemeState? fromJson(Map<String, dynamic> json) {
    try {
      final isDark = json['isDark'] as bool? ?? false;
      return isDark ? const ThemeDark() : const ThemeLight();
    } catch (_) {
      return const ThemeLight();
    }
  }

  @override
  Map<String, dynamic>? toJson(ThemeState state) {
    return {'isDark': state is ThemeDark};
  }
}
