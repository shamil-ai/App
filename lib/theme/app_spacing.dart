import 'dart:math' as math;
import 'package:flutter/material.dart';

/// Spacing, radii, breakpoints, shadows, and CSS clamp() helpers from design_spec.md.
class AppSpacing {
  AppSpacing._();

  // Radii
  static const double radiusSm = 6.0;
  static const double radiusBtn = 8.0;
  static const double radiusInput = 10.0;
  static const double radiusMd = 12.0; // --radius-md
  static const double radiusChip = 15.0;
  static const double radiusCard16 = 16.0;
  static const double radiusLg = 20.0; // --radius-lg
  static const double radiusSheet = 24.0;
  static const double radiusFestHero = 30.0;
  static const double radiusPill = 50.0;

  // Common spacing
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 15.0;
  static const double lg = 20.0;
  static const double xl = 30.0;
  static const double xxl = 40.0;
  static const double sectionVertical = 80.0;
  static const double maxContainerWidth = 1200.0;

  // Durations matching live JS/CSS
  static const Duration fadeLoadDuration = Duration(milliseconds: 1000);
  static const Duration scrollAnimDuration = Duration(milliseconds: 800);
  static const Duration charRevealDuration = Duration(milliseconds: 150);
  static const Duration testimonialInterval = Duration(milliseconds: 5000);
  static const Duration testimonialFadeDuration = Duration(milliseconds: 500);
  static const Duration sheetSlideDuration = Duration(milliseconds: 400);
  static const Duration overlayFadeDuration = Duration(milliseconds: 300);
  static const Duration chatBotDelay = Duration(milliseconds: 500);
  static const Duration contactSubmitDelay = Duration(milliseconds: 600);
  static const Duration typingLoopDuration = Duration(milliseconds: 1400);

  // Easings matching CSS cubic-bezier curves
  static const Curve scrollRevealCurve = Cubic(0.25, 0.46, 0.45, 0.94);
  static const Curve sheetSpringCurve = Cubic(0.175, 0.885, 0.32, 1.1);
  static const Curve contactEaseCurve = Cubic(0.16, 1.0, 0.3, 1.0);

  // Breakpoint helpers
  static double screenWidth(BuildContext context) =>
      MediaQuery.of(context).size.width;

  static double screenHeight(BuildContext context) =>
      MediaQuery.of(context).size.height;

  static bool isSmallPhone480(BuildContext context) =>
      screenWidth(context) <= 480;

  static bool isMobile600(BuildContext context) => screenWidth(context) <= 600;

  static bool isTabletOrBelow768(BuildContext context) =>
      screenWidth(context) <= 768;

  static bool isBelow992(BuildContext context) => screenWidth(context) <= 991;

  /// Mirrors CSS .container width rules: 96% <=600px, 90% 601-1024px, 92% >1024px (max 1200).
  static double containerHorizontalPadding(BuildContext context) {
    final w = screenWidth(context);
    if (w <= 600) {
      return math.max(12.0, (w * 0.02) + 5.0);
    }
    final targetW = w <= 1024 ? w * 0.90 : math.min(w * 0.92, maxContainerWidth);
    return math.max(16.0, (w - targetW) / 2);
  }

  /// Evaluates CSS clamp(minPx, vwPercent * vw / 100, maxPx) accurately.
  static double clampVw(
    BuildContext context, {
    required double minPx,
    required double vwPercent,
    required double maxPx,
  }) {
    final vwValue = screenWidth(context) * (vwPercent / 100.0);
    return vwValue.clamp(minPx, maxPx).toDouble();
  }

  // Shadows from CSS :root
  static const List<BoxShadow> shadowSm = [
    BoxShadow(
      color: Color(0x0D000000), // rgba(0,0,0,0.05)
      blurRadius: 4,
      offset: Offset(0, 2),
    ),
  ];

  static const List<BoxShadow> shadowMd = [
    BoxShadow(
      color: Color(0x0D000000),
      blurRadius: 15,
      spreadRadius: -3,
      offset: Offset(0, 10),
    ),
    BoxShadow(
      color: Color(0x08000000),
      blurRadius: 6,
      spreadRadius: -2,
      offset: Offset(0, 4),
    ),
  ];

  static const List<BoxShadow> shadowLg = [
    BoxShadow(
      color: Color(0x1A000000),
      blurRadius: 25,
      spreadRadius: -5,
      offset: Offset(0, 20),
    ),
    BoxShadow(
      color: Color(0x0A000000),
      blurRadius: 10,
      spreadRadius: -5,
      offset: Offset(0, 10),
    ),
  ];

  static const List<BoxShadow> yellowButtonShadow = [
    BoxShadow(
      color: Color(0x66F4C542), // rgba(244, 197, 66, 0.4)
      blurRadius: 14,
      offset: Offset(0, 4),
    ),
  ];

  static const List<BoxShadow> fabShadow = [
    BoxShadow(
      color: Color(0x33000000),
      blurRadius: 15,
      offset: Offset(0, 4),
    ),
  ];

  static const List<BoxShadow> chatFabShadow = [
    BoxShadow(
      color: Color(0x4D000000),
      blurRadius: 15,
      offset: Offset(0, 4),
    ),
  ];

  static const List<BoxShadow> admissionCardShadow = [
    BoxShadow(
      color: Color(0x14000000),
      blurRadius: 30,
      offset: Offset(0, 10),
    ),
  ];

  static const List<BoxShadow> greenButtonShadow = [
    BoxShadow(
      color: Color(0x33059669),
      blurRadius: 12,
      offset: Offset(0, 4),
    ),
  ];

  static const List<BoxShadow> contactSubmitShadow = [
    BoxShadow(
      color: Color(0x40059669),
      blurRadius: 14,
      offset: Offset(0, 4),
    ),
  ];

  static const List<BoxShadow> loginCardShadow = [
    BoxShadow(
      color: Color(0x1A000000),
      blurRadius: 25,
      offset: Offset(0, 10),
    ),
  ];

  static const List<BoxShadow> dashboardCardShadow = [
    BoxShadow(
      color: Color(0x0D000000),
      blurRadius: 20,
      offset: Offset(0, 8),
    ),
  ];

  static const List<BoxShadow> dashboardAvatarShadow = [
    BoxShadow(
      color: Color(0x1A000000),
      blurRadius: 10,
      offset: Offset(0, 4),
    ),
  ];

  static const List<BoxShadow> dashboardSectionShadow = [
    BoxShadow(
      color: Color(0x0D000000),
      blurRadius: 15,
      offset: Offset(0, 5),
    ),
  ];
}
