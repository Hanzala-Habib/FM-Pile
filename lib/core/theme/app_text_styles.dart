import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTextStyles {
  static TextStyle get headline1 => GoogleFonts.poppins(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: AppColors.onBackground,
  );

  static TextStyle get bodyText1 =>
      GoogleFonts.poppins(fontSize: 16, color: AppColors.onBackground);

  static TextStyle get button => GoogleFonts.poppins(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.onPrimary,
  );

  static TextStyle get tabLabel =>
      GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600);
  static TextStyle get sectionTitle => GoogleFonts.poppins(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: AppColors.onBackground,
  );

  static TextStyle get title => GoogleFonts.poppins(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: AppColors.onBackground,
  );

  static TextStyle get price => GoogleFonts.poppins(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.primary,
  );

  static TextStyle get subtitle =>
      GoogleFonts.poppins(fontSize: 14, color: AppColors.secondary);
}
