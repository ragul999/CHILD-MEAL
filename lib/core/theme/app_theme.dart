import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_typography.dart';

class AppTheme {
  static ThemeData light() {
    return _theme(
      brightness: Brightness.light,
      scheme: const ColorScheme(
        brightness: Brightness.light,
        primary: AppColors.mintDark,
        onPrimary: AppColors.white,
        primaryContainer: AppColors.mintSoft,
        onPrimaryContainer: AppColors.ink,
        secondary: AppColors.orangeDark,
        onSecondary: AppColors.white,
        secondaryContainer: AppColors.orangeSoft,
        onSecondaryContainer: AppColors.ink,
        tertiary: AppColors.mint,
        onTertiary: AppColors.ink,
        tertiaryContainer: AppColors.cream,
        onTertiaryContainer: AppColors.ink,
        error: Color(0xFFB3261E),
        onError: AppColors.white,
        errorContainer: Color(0xFFF9DEDC),
        onErrorContainer: Color(0xFF410E0B),
        surface: AppColors.cream,
        onSurface: AppColors.ink,
        surfaceContainerLow: AppColors.white,
        surfaceContainer: AppColors.cream,
        surfaceContainerHigh: AppColors.mintSoft,
        outline: Color(0xFF82978E),
        outlineVariant: Color(0xFFC9D7D1),
        shadow: Color(0xFF000000),
        scrim: Color(0xFF000000),
        inverseSurface: AppColors.ink,
        onInverseSurface: AppColors.cream,
        inversePrimary: AppColors.mint,
      ),
    );
  }

  static ThemeData dark() {
    return _theme(
      brightness: Brightness.dark,
      scheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: AppColors.mint,
        onPrimary: AppColors.ink,
        primaryContainer: Color(0xFF285947),
        onPrimaryContainer: AppColors.darkOnSurface,
        secondary: AppColors.orange,
        onSecondary: AppColors.ink,
        secondaryContainer: Color(0xFF6B3A24),
        onSecondaryContainer: AppColors.darkOnSurface,
        tertiary: AppColors.cream,
        onTertiary: AppColors.ink,
        tertiaryContainer: Color(0xFF514631),
        onTertiaryContainer: AppColors.darkOnSurface,
        error: Color(0xFFFFB4AB),
        onError: Color(0xFF690005),
        errorContainer: Color(0xFF93000A),
        onErrorContainer: Color(0xFFFFDAD6),
        surface: AppColors.darkSurface,
        onSurface: AppColors.darkOnSurface,
        surfaceContainerLow: AppColors.darkSurfaceContainer,
        surfaceContainer: Color(0xFF2A3933),
        surfaceContainerHigh: Color(0xFF35483F),
        outline: Color(0xFF8EA59B),
        outlineVariant: Color(0xFF3E514A),
        shadow: Color(0xFF000000),
        scrim: Color(0xFF000000),
        inverseSurface: AppColors.darkOnSurface,
        onInverseSurface: AppColors.ink,
        inversePrimary: AppColors.mintDark,
      ),
    );
  }

  static ThemeData _theme({
    required Brightness brightness,
    required ColorScheme scheme,
  }) {
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      textTheme: AppTypography.textTheme(brightness),
      scaffoldBackgroundColor: scheme.surface,
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
        elevation: 0,
        centerTitle: false,
      ),
      navigationBarTheme: NavigationBarThemeData(
        indicatorColor: scheme.secondaryContainer,
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => TextStyle(
            fontWeight: states.contains(WidgetState.selected)
                ? FontWeight.w700
                : FontWeight.w500,
          ),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(52),
          backgroundColor: scheme.primary,
          foregroundColor: scheme.onPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size.fromHeight(52),
          foregroundColor: scheme.primary,
          side: BorderSide(color: scheme.outline),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(foregroundColor: scheme.primary),
      ),
      cardTheme: CardThemeData(
        color: scheme.surfaceContainerLow,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: scheme.secondaryContainer,
        selectedColor: scheme.primaryContainer,
        side: BorderSide.none,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: scheme.surfaceContainerLow,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: scheme.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: scheme.primary, width: 2),
        ),
      ),
    );
  }
}
