import 'package:flutter/material.dart';

/// Central place for the app's visual identity.
///
/// This is the optional bonus: a custom Material 3 theme built from a
/// single seed colour, with a few component tweaks on top.
abstract final class AppTheme {
  /// Brand colour used to generate the whole colour scheme.
  static const Color seedColor = Color(0xFF4F46E5);

  /// Soft background used behind the page content.
  static const Color backgroundColor = Color(0xFFF6F6FB);

  static ThemeData get light {
    final ColorScheme colorScheme = ColorScheme.fromSeed(seedColor: seedColor)
        .copyWith(primary: seedColor);

    final ThemeData base = ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: backgroundColor,
    );

    return base.copyWith(
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        centerTitle: true,
        elevation: 0,
        titleTextStyle: base.textTheme.titleLarge?.copyWith(
          color: colorScheme.onPrimary,
          fontWeight: FontWeight.w600,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(0, 52),
          padding: const EdgeInsets.symmetric(horizontal: 24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: Colors.white,
        selectedItemColor: colorScheme.primary,
        unselectedItemColor: Colors.grey.shade600,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600),
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),
    );
  }
}
