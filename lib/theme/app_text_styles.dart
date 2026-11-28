import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_spacing.dart';

/// Typography styles matching Poppins, Pacifico, and NotoSansMalayalam fallback.
class AppTextStyles {
  AppTextStyles._();

  static const String fontPoppins = 'Poppins';
  static const String fontPacifico = 'Pacifico';
  static const List<String> malayalamFallback = ['NotoSansMalayalam'];

  static TextStyle base({
    double fontSize = 14,
    FontWeight fontWeight = FontWeight.w400,
    Color color = AppColors.textDark,
    double? height,
    double? letterSpacing,
    FontStyle fontStyle = FontStyle.normal,
    String fontFamily = fontPoppins,
    List<Shadow>? shadows,
  }) {
    return TextStyle(
      fontFamily: fontFamily,
      fontFamilyFallback: malayalamFallback,
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
      fontStyle: fontStyle,
      shadows: shadows,
    );
  }

  static TextStyle body(BuildContext context, {Color? color}) {
    final w = AppSpacing.screenWidth(context);
    final size = w <= 600 ? 14.0 : (w <= 1024 ? 15.0 : 16.0);
    return base(
      fontSize: size,
      color: color ?? AppColors.textMuted,
      height: 1.6,
    );
  }

  static TextStyle topBarBrand(BuildContext context) {
    final small = AppSpacing.isSmallPhone480(context);
    return base(
      fontSize: small ? 11.5 : 13.0,
      fontWeight: FontWeight.w700,
      color: AppColors.white,
      letterSpacing: 0.5,
    );
  }

  static TextStyle topBarLoginBtn(BuildContext context) {
    final small = AppSpacing.isSmallPhone480(context);
    return base(
      fontSize: small ? 11.0 : 12.0,
      fontWeight: FontWeight.w600,
      color: AppColors.primaryGreen,
    );
  }

  static TextStyle navLink({bool active = false, double fontSize = 15.0}) {
    return base(
      fontSize: fontSize,
      fontWeight: FontWeight.w500,
      color: active ? AppColors.primaryGreen : AppColors.textDark,
    );
  }

  static TextStyle heroTitle(BuildContext context) {
    return base(
      fontSize: AppSpacing.clampVw(context, minPx: 32, vwPercent: 5, maxPx: 56),
      fontWeight: FontWeight.w700,
      color: AppColors.white,
      height: 1.3,
      letterSpacing: 1.0,
      shadows: const [
        Shadow(
          color: Color(0x66000000),
          blurRadius: 10,
          offset: Offset(2, 2),
        ),
      ],
    );
  }

  static TextStyle projectsBannerTitle(BuildContext context) {
    return base(
      fontSize: AppSpacing.clampVw(context, minPx: 35.2, vwPercent: 5, maxPx: 56),
      fontWeight: FontWeight.w700,
      color: AppColors.white,
      letterSpacing: 2.0,
      shadows: const [
        Shadow(
          color: Color(0x1A000000),
          blurRadius: 8,
          offset: Offset(2, 2),
        ),
      ],
    );
  }

  static TextStyle festHeroTitle(BuildContext context) {
    final size = AppSpacing.isTabletOrBelow768(context)
        ? 44.8
        : AppSpacing.clampVw(context, minPx: 40, vwPercent: 6, maxPx: 72);
    return base(
      fontFamily: fontPacifico,
      fontSize: size,
      fontWeight: FontWeight.w400,
      color: AppColors.white,
      letterSpacing: 2.0,
      shadows: const [
        Shadow(
          color: Color(0x1A000000),
          blurRadius: 10,
          offset: Offset(2, 2),
        ),
      ],
    );
  }

  static TextStyle festHeroSubtitle(BuildContext context) {
    return base(
      fontSize: AppSpacing.clampVw(context, minPx: 17.6, vwPercent: 3, maxPx: 24),
      fontWeight: FontWeight.w600,
      color: AppColors.paleGreen,
      letterSpacing: 1.0,
    );
  }

  static TextStyle contactHeroTitle(BuildContext context) {
    return base(
      fontSize: AppSpacing.clampVw(context, minPx: 32, vwPercent: 5, maxPx: 48),
      fontWeight: FontWeight.w700,
      color: AppColors.white,
      letterSpacing: 1.0,
      shadows: const [
        Shadow(
          color: Color(0x4D000000),
          blurRadius: 8,
          offset: Offset(2, 2),
        ),
      ],
    );
  }

  static TextStyle subTitleEyebrow({Color color = AppColors.eyebrowAmber}) {
    return base(
      fontSize: 14.0,
      fontWeight: FontWeight.w600,
      color: color,
      letterSpacing: 1.0,
    );
  }

  static TextStyle sectionHeading({Color color = AppColors.textDark, double fontSize = 28.0}) {
    return base(
      fontSize: fontSize,
      fontWeight: FontWeight.w700,
      color: color,
      height: 1.3,
    );
  }

  static TextStyle cardTitle({Color color = AppColors.textDark}) {
    return base(
      fontSize: 22.0,
      fontWeight: FontWeight.w700,
      color: color,
    );
  }

  static TextStyle counterNumberHome(BuildContext context) {
    return base(
      fontSize: AppSpacing.clampVw(context, minPx: 32, vwPercent: 5, maxPx: 44.8),
      fontWeight: FontWeight.w700,
      color: AppColors.lightGreen,
    );
  }

  static TextStyle counterNumberFest() {
    return base(
      fontSize: 48.0,
      fontWeight: FontWeight.w700,
      color: AppColors.primaryGreen,
    );
  }

  static TextStyle yellowButton() {
    return base(
      fontSize: 13.0,
      fontWeight: FontWeight.w700,
      color: const Color(0xFF000000),
    );
  }
}
