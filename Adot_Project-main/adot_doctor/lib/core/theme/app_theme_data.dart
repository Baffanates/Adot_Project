import 'package:adot_doctor/core/colors/colors.dart';
import 'package:flutter/material.dart';

ThemeData appThemeData(BuildContext context) {
  return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: Colors.white,
      appBarTheme: AppBarTheme(
          elevation: 0,
          backgroundColor: Colors.white,
          scrolledUnderElevation: 0),
      colorSchemeSeed: ThemeColors.primary,
      bottomSheetTheme: BottomSheetThemeData(backgroundColor: Colors.white));
}
