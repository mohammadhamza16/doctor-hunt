import 'package:doctor_hunt/core/router/route_names.dart';
import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  final bool isDarkMode;
  final Function(bool)? onThemeChanged;

  const SettingsScreen({
    super.key,
    required this.isDarkMode,
    this.onThemeChanged,
  });

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late bool _currentDarkMode;

  @override
  void initState() {
    super.initState();
    _currentDarkMode = widget.isDarkMode;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ListTile(
                title: const Text('Dark Mode'),
                trailing: Switch(
                  value: _currentDarkMode,
                  onChanged: (value) {
                    setState(() {
                      _currentDarkMode = value;
                    });
                    widget.onThemeChanged?.call(value);
                  },
                ),
              ),
              const Divider(),
              ListTile(
                title: const Text('Help Center'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () =>
                    Navigator.pushNamed(context, RouteNames.helpCenter),
              ),
              const Divider(),
              ListTile(
                title: const Text('Privacy Policy'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () => Navigator.pushNamed(context, RouteNames.privacy),
              ),
              const Divider(),
            ],
          ),
        ),
      ),
    );
  }
}
