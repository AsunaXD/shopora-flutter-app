import 'package:material_ui/material_ui.dart';

/// App color palette inspired by the coral-red, crisp white, and charcoal references.
class AppColors {
  AppColors._();

  // Brand (Coral Red from Image 1 + Charcoal accents from Image 5)
  static const Color primary = Color(0xFFF24B4B);
  static const Color primaryDark = Color(0xFFD93838);
  static const Color primarySoft = Color(0xFFFFEEEE);
  static const Color charcoal = Color(0xFF171923);
  static const Color charcoalSoft = Color(0xFF2D3142);

  // Neutrals
  static const Color background = Color(0xFFF7F8FA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF2F4F7);
  static const Color productImageBg = Color(0xFFF5F6F8);
  static const Color border = Color(0xFFE6E8EC);
  static const Color divider = Color(0xFFECEEF2);

  // Text
  static const Color textPrimary = Color(0xFF171923);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textHint = Color(0xFF9CA3AF);
  static const Color textOnPrimary = Color(0xFFFFFFFF);

  // Semantic
  static const Color star = Color(0xFFF59E0B);
  static const Color success = Color(0xFF16A34A);
  static const Color successSoft = Color(0xFFECFDF3);
  static const Color warning = Color(0xFFD97706);
  static const Color error = Color(0xFFDC2626);
  static const Color errorSoft = Color(0xFFFEF2F2);

  // Category pastel circles (subtle soft tinting)
  static const Color chipAll = Color(0xFFFFEEEE);
  static const Color chipMen = Color(0xFFEFF6FF);
  static const Color chipWomen = Color(0xFFFDF2F8);
  static const Color chipJewelry = Color(0xFFFFFBEB);
  static const Color chipElectronics = Color(0xFFF0FDF4);
}
