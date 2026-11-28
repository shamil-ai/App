import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'app_colors.dart';
import 'app_text_styles.dart';

/// App-wide ThemeData locking font family and stripping default Material ripples.
class AppTheme {
  AppTheme._();

  static const SystemUiOverlayStyle statusBarStyle = SystemUiOverlayStyle(
    statusBarColor: AppColors.primaryGreen,
    statusBarIconBrightness: Brightness.light,
    statusBarBrightness: Brightness.dark,
  );

  static ThemeData get theme {
    return ThemeData(
      useMaterial3: false,
      fontFamily: AppTextStyles.fontPoppins,
      scaffoldBackgroundColor: AppColors.bgColor,
      primaryColor: AppColors.primaryGreen,
      colorScheme: const ColorScheme.light(
        primary: AppColors.primaryGreen,
        secondary: AppColors.lightGreen,
        surface: AppColors.white,
        onPrimary: AppColors.white,
        onSurface: AppColors.textDark,
      ),
      // Prevent default Material splash/ripple colors from leaking into the web clone
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      hoverColor: Colors.transparent,
      focusColor: Colors.transparent,
      splashFactory: NoSplash.splashFactory,
      textTheme: const TextTheme(
        bodyLarge: TextStyle(
          fontFamily: AppTextStyles.fontPoppins,
          fontFamilyFallback: AppTextStyles.malayalamFallback,
          color: AppColors.textDark,
        ),
        bodyMedium: TextStyle(
          fontFamily: AppTextStyles.fontPoppins,
          fontFamilyFallback: AppTextStyles.malayalamFallback,
          color: AppColors.textDark,
        ),
      ),
      appBarTheme: const AppBarTheme(
        systemOverlayStyle: statusBarStyle,
        backgroundColor: AppColors.white,
        foregroundColor: AppColors.textDark,
        elevation: 0,
      ),
    );
  }
}
