import 'package:doctor_hunt/core/theme/theme_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ToggelTheme extends StatelessWidget {
  const ToggelTheme({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Theme Switcher')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            context.read<ThemeCubit>().toggleTheme(); // Switch theme
          },
          child: Text('Toggle Theme'),
        ),
      ),
    );
  }
}
