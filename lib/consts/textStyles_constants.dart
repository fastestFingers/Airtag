// ignore_for_file: file_names

import 'package:airtag/consts/responsive_constants.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTextStyles {
  // Small phone text styles (based on ResponsiveSizes.smallPhone['fontSize'])
  static TextStyle smallPhoneSmall = GoogleFonts.hanaleiFill(
    fontWeight: FontWeight.w400,
    fontStyle: FontStyle.normal,
    fontSize: ResponsiveSizes.smallPhone['fontSize']['small'], // 12.0
    height: 1.0, // 100% line-height
    letterSpacing: 0.0, // 0% letter-spacing
  );

  static TextStyle smallPhoneRegular = GoogleFonts.hanaleiFill(
    fontWeight: FontWeight.w400,
    fontStyle: FontStyle.normal,
    fontSize: ResponsiveSizes.smallPhone['fontSize']['regular'], // 14.0
    height: 1.0,
    letterSpacing: 0.0,
  );

  static TextStyle smallPhoneLarge = GoogleFonts.hanaleiFill(
    fontWeight: FontWeight.w400,
    fontStyle: FontStyle.normal,
    fontSize: ResponsiveSizes.smallPhone['fontSize']['large'], // 16.0
    height: 1.0,
    letterSpacing: 0.0,
  );

  static TextStyle smallPhoneHeading = GoogleFonts.hanaleiFill(
    fontWeight: FontWeight.w400,
    fontStyle: FontStyle.normal,
    fontSize: ResponsiveSizes.smallPhone['fontSize']['heading'], // 20.0
    height: 1.0,
    letterSpacing: 0.0,
  );

  // Big phone text styles (based on ResponsiveSizes.bigPhone['fontSize'])
  static TextStyle bigPhoneSmall = GoogleFonts.hanaleiFill(
    fontWeight: FontWeight.w400,
    fontStyle: FontStyle.normal,
    fontSize: ResponsiveSizes.bigPhone['fontSize']['small'], // 14.0
    height: 1.0, // 100% line-height
    letterSpacing: 0.0, // 0% letter-spacing
  );

  static TextStyle bigPhoneRegular = GoogleFonts.hanaleiFill(
    fontWeight: FontWeight.w400,
    fontStyle: FontStyle.normal,
    fontSize: ResponsiveSizes.bigPhone['fontSize']['regular'], // 16.0
    height: 1.0,
    letterSpacing: 0.0,
  );

  static TextStyle bigPhoneLarge = GoogleFonts.hanaleiFill(
    fontWeight: FontWeight.w400,
    fontStyle: FontStyle.normal,
    fontSize: ResponsiveSizes.bigPhone['fontSize']['large'], // 18.0
    height: 1.0,
    letterSpacing: 0.0,
  );

  static TextStyle bigPhoneHeading = GoogleFonts.hanaleiFill(
    fontWeight: FontWeight.w400,
    fontStyle: FontStyle.normal,
    fontSize: ResponsiveSizes.bigPhone['fontSize']['heading'], // 24.0
    height: 1.0,
    letterSpacing: 0.0,
  );
}