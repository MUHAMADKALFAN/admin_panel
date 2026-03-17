import 'package:flutter/material.dart';

class ThemeProvider extends ChangeNotifier {
  bool _dark = false;

  bool get isDark => _dark;

  ThemeMode get mode => _dark ? ThemeMode.dark : ThemeMode.light;

  void toggle() {
    _dark = !_dark;
    notifyListeners();
  }
}
