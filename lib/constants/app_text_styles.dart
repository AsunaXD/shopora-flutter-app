import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

/// Base font sizes (scaled with `.sp` via ScreenUtil in AppTextStyles).
class AppFontSizes {
  AppFontSizes._();

  static const double display = 28;
  static const double headline = 22;
  static const double titleLarge = 18;
  static const double titleMedium = 16;
  static const double bodyLarge = 15;
  static const double bodyMedium = 13.5;
  static const double bodySmall = 12;
  static const double labelLarge = 14;
  static const double labelSmall = 11;
}

/// Responsive text styles powered by flutter_screenutil.
/// Call these inside build methods after ScreenUtilInit has initialized.
class AppTextStyles {
  AppTextStyles._();

  static const String? fontFamily = null;

  static TextStyle get display => TextStyle(
        fontFamily: fontFamily,
        fontSize: AppFontSizes.display.sp,
        fontWeight: FontWeight.w800,
        color: AppColors.textPrimary,
        letterSpacing: -0.6,
        height: 1.15,
      );

  static TextStyle get headline => TextStyle(
        fontFamily: fontFamily,
        fontSize: AppFontSizes.headline.sp,
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
        letterSpacing: -0.35,
        height: 1.2,
      );

  static TextStyle get titleLarge => TextStyle(
        fontFamily: fontFamily,
        fontSize: AppFontSizes.titleLarge.sp,
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
        letterSpacing: -0.2,
      );

  static TextStyle get titleMedium => TextStyle(
        fontFamily: fontFamily,
        fontSize: AppFontSizes.titleMedium.sp,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
      );

  static TextStyle get bodyLarge => TextStyle(
        fontFamily: fontFamily,
        fontSize: AppFontSizes.bodyLarge.sp,
        fontWeight: FontWeight.w400,
        color: AppColors.textPrimary,
        height: 1.45,
      );

  static TextStyle get bodyMedium => TextStyle(
        fontFamily: fontFamily,
        fontSize: AppFontSizes.bodyMedium.sp,
        fontWeight: FontWeight.w400,
        color: AppColors.textSecondary,
        height: 1.45,
      );

  static TextStyle get bodySmall => TextStyle(
        fontFamily: fontFamily,
        fontSize: AppFontSizes.bodySmall.sp,
        fontWeight: FontWeight.w400,
        color: AppColors.textSecondary,
      );

  static TextStyle get labelLarge => TextStyle(
        fontFamily: fontFamily,
        fontSize: AppFontSizes.labelLarge.sp,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
      );

  static TextStyle get labelSmall => TextStyle(
        fontFamily: fontFamily,
        fontSize: AppFontSizes.labelSmall.sp,
        fontWeight: FontWeight.w600,
        color: AppColors.textSecondary,
      );

  static TextStyle get price => TextStyle(
        fontFamily: fontFamily,
        fontSize: 16.sp,
        fontWeight: FontWeight.w800,
        color: AppColors.textPrimary,
        letterSpacing: -0.2,
      );

  static TextStyle get button => TextStyle(
        fontFamily: fontFamily,
        fontSize: AppFontSizes.bodyLarge.sp,
        fontWeight: FontWeight.w700,
        color: AppColors.textOnPrimary,
      );

  static TextTheme get textTheme => TextTheme(
        displaySmall: display,
        headlineSmall: headline,
        titleLarge: titleLarge,
        titleMedium: titleMedium,
        bodyLarge: bodyLarge,
        bodyMedium: bodyMedium,
        bodySmall: bodySmall,
        labelLarge: labelLarge,
        labelSmall: labelSmall,
      );
}
