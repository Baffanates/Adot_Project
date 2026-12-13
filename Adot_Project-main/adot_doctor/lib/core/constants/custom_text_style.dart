import 'package:adot_doctor/core/colors/colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomTextStyle {
  static TextStyle nextStyle = GoogleFonts.inter(
    fontSize: 16,
    color: Colors.white,
    fontWeight: FontWeight.w500,
  );
  static TextStyle bodyGray =
      GoogleFonts.inter(fontSize: 16, color: ThemeColors.grey);
  static TextStyle bodyGraySmall =
      GoogleFonts.inter(fontSize: 14, color: ThemeColors.grey);
  static TextStyle titleBlack =
      GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w500);
  static TextStyle titleBlack2 =
      GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w400);
  static TextStyle titleBlack3 =
      GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w400);
  static TextStyle blackTextSmall =
      GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w400);
  static TextStyle whiteTextSmall = GoogleFonts.inter(
      fontSize: 14, fontWeight: FontWeight.w400, color: Colors.white);
  static TextStyle bodyPrimary =
      GoogleFonts.inter(fontSize: 16, color: ThemeColors.primary);
  static TextStyle whiteTextMedium = GoogleFonts.inter(
      fontSize: 14, fontWeight: FontWeight.w400, color: Colors.white);
}
