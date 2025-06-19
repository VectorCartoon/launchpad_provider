import 'package:flutter/material.dart';

class ThemeProvider with ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;

  ThemeMode get themeMode => _themeMode;

  // Optional: A toggle function for user control
  void toggleTheme(BuildContext context) {
    final Brightness currentAppBrightness = Theme.of(context).brightness;
    _themeMode =
        currentAppBrightness == Brightness.light
            ? ThemeMode.dark
            : ThemeMode.light;
    notifyListeners();
  }
}
