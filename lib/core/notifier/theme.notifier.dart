import 'package:flutter/material.dart';

import '../theme_colors.dart';

class ThemeNotifier extends ChangeNotifier {
  TypeColors _currentTheme = TypeColors.blue;
  TypeColors get currentTheme => _currentTheme;
  ThemeData get currentThemeData => ThemeColors.getTheme(_currentTheme);

  void setTheme(TypeColors themeType) {
    if (_currentTheme != themeType) {
      _currentTheme = themeType;
      notifyListeners();
    }
  }
}
