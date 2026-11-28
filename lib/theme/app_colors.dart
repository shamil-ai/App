import 'package:flutter/material.dart';

/// Exact color tokens extracted from docs/design_spec.md (live site CSS).
class AppColors {
  AppColors._();

  // Brand Greens
  static const Color primaryGreen = Color(0xFF059669); // --primary-green
  static const Color primaryGreenDark = Color(0xFF047857); // login button hover
  static const Color lightGreen = Color(0xFF10B981); // --light-green
  static const Color brandGreenGallery = Color(0xFF0E9F6E); // alif-gallery brand-green
  static const Color paleGreen = Color(0xFFD1FAE5); // --pale-green

  // Backgrounds & Surfaces
  static const Color bgColor = Color(0xFFF8FAFC); // --bg-color (Main/Projects/Fest/Login/Contact)
  static const Color bgAdmission = Color(0xFFF4F4F9); // admission.css --bg-color
  static const Color bgDashboard = Color(0xFFF4F7FA); // candidate-dashboard.css --bg-color
  static const Color bgGallery = Color(0xFFF9FAFB); // Tailwind bg-gray-50
  static const Color white = Color(0xFFFFFFFF); // --white / --card-bg
  static const Color cardBg = Color(0xFFFFFFFF);

  // Text Colors
  static const Color textDark = Color(0xFF0F172A); // --text-dark (also dark section bg)
  static const Color textMuted = Color(0xFF64748B); // --text-muted
  static const Color eyebrowAmber = Color(0xFFB45309); // .sub-title

  // Accent Yellow
  static const Color yellowGold = Color(0xFFF4C542); // --yellow-gold
  static const Color yellowHover = Color(0xFFFFD659); // .btn-yellow:hover

  // Neutrals & Borders
  static const Color darkSlate = Color(0xFF1E293B); // .btn-login-dark & hero fallback
  static const Color slate100 = Color(0xFFF1F5F9); // card subtle border / input bg
  static const Color slate200 = Color(0xFFE2E8F0); // input/card border
  static const Color slate300 = Color(0xFFCBD5E1); // input border / sheet handle
  static const Color slate400 = Color(0xFF94A3B8); // counter label

  // Footer Colors
  static const Color footerText = Color(0xFFE2E8F0);
  static const Color footerDesc = Color(0xFFCBD5E1);
  static const Color footerLink = Color(0xFFF8FAFC);
  static const Color footerBorder = Color(0x1AFFFFFF); // rgba(255,255,255,0.1)

  // Overlays & Gradients
  static const Color heroOverlay = Color(0x8C0F172A); // rgba(15, 23, 42, 0.55)
  static const Color contactHeroOverlay = Color(0x990F172A); // rgba(15, 23, 42, 0.6)
  static const Color sheetOverlay = Color(0x660F172A); // rgba(15, 23, 42, 0.4)
  static const Color audioBtnBg = Color(0x99000000); // rgba(0, 0, 0, 0.6)
  static const Color white25 = Color(0x40FFFFFF); // rgba(255,255,255,0.25)
  static const Color white40 = Color(0x66FFFFFF); // rgba(255,255,255,0.4)
  static const Color white20 = Color(0x33FFFFFF); // rgba(255,255,255,0.2)
  static const Color white30 = Color(0x4DFFFFFF); // rgba(255,255,255,0.3)
  static const Color black20 = Color(0x33000000); // rgba(0,0,0,0.2)
  static const Color black60 = Color(0x99000000); // rgba(0,0,0,0.6)
  static const Color lightboxBackdrop = Color(0xF2000000); // bg-black/95
  static const Color borderSubtle = Color(0x0D000000); // rgba(0,0,0,0.05)

  // Specific Feature Colors
  static const Color whatsappGreen = Color(0xFF25D366);
  static const Color logoutRed = Color(0xFFEF4444);
  static const Color logoutRedHover = Color(0xFFDC2626);
  static const Color badgeSuccess = Color(0xFF28A745);
  static const Color bootstrapPrimary = Color(0xFF007BFF);
  static const Color announcementBg = Color(0xFFEEF2FF);
  static const Color announcementBorder = Color(0xFFC7D2FE);

  // Dashboard Gradients
  static const Color profileGradStart = Color(0xFFE0F2FE);
  static const Color profileGradEnd = Color(0xFFF0FDF4);
  static const Color bannerGradStart = Color(0xFF065F46);
  static const Color bannerGradEnd = Color(0xFF0284C7);

  // Gradients
  static const LinearGradient greenGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryGreen, lightGreen],
  );

  static const LinearGradient festCardBannerGradient = LinearGradient(
    begin: Alignment.bottomLeft,
    end: Alignment.topRight,
    colors: [paleGreen, slate200],
  );

  static const LinearGradient loginVideoOverlayGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0x330F172A), Color(0xCC059669)],
  );
}
