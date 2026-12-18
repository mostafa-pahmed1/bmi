import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppTheme {
  // The light theme.
  static ThemeData light = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.light.scaffoldBackground,
  );

  // The dark theme.
  static ThemeData dark = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.dark.scaffoldBackground,
  );
}
