import 'package:flutter/material.dart';

import 'app_palette.dart';
import 'app_tokens.dart';

/// Light and dark themes built from the brief's palette.
abstract final class AppTheme {
  static const _spacing = AppSpacing();

  static ThemeData light() {
    final scheme = ColorScheme.fromSeed(seedColor: AppPalette.brand).copyWith(
      primary: AppPalette.brand,
      onPrimary: Colors.white,
      primaryContainer: AppPalette.mist,
      onPrimaryContainer: AppPalette.ink,
      error: AppPalette.danger,
      onError: Colors.white,
      surface: AppPalette.canvasLight,
      onSurface: AppPalette.ink,
      onSurfaceVariant: AppPalette.mutedLight,
      outline: AppPalette.outlineLight,
      outlineVariant: AppPalette.outlineLight,
      inverseSurface: AppPalette.ink,
      onInverseSurface: Colors.white,
      inversePrimary: AppPalette.brandLight,
    );
    return _build(
      scheme,
      snackAction: AppPalette.retryAmber,
      const NoticeColors(
        unreadCard: Colors.white,
        readCard: Color(0xFFFBFCFD),
        unreadBorder: Color(0xFFBFE6F0),
        readBorder: AppPalette.outlineLight,
        iconWell: AppPalette.mist,
        iconWellRead: Color(0xFFF0F4F6),
        muted: AppPalette.mutedLight,
        skeleton: Color(0xFFE2E8EC),
        newBadgeBackground: AppPalette.mist,
        newBadgeForeground: Color(0xFF066A82),
        dangerWell: Color(0xFFFCE4E4),
        readOpacity: 0.55,
      ),
    );
  }

  static ThemeData dark() {
    final scheme =
        ColorScheme.fromSeed(
          seedColor: AppPalette.brand,
          brightness: Brightness.dark,
        ).copyWith(
          primary: AppPalette.brandLight,
          onPrimary: AppPalette.inkDeep,
          primaryContainer: const Color(0xFF12404F),
          onPrimaryContainer: AppPalette.mist,
          error: const Color(0xFFF2797D),
          onError: AppPalette.inkDeep,
          surface: AppPalette.inkDeep,
          onSurface: const Color(0xFFE7F1F4),
          onSurfaceVariant: AppPalette.mutedDark,
          outline: AppPalette.outlineDark,
          outlineVariant: AppPalette.outlineDark,
          inverseSurface: AppPalette.mist,
          onInverseSurface: AppPalette.ink,
          inversePrimary: AppPalette.brand,
        );
    return _build(
      scheme,
      snackAction: AppPalette.retryAmberDark,
      const NoticeColors(
        unreadCard: AppPalette.inkRaised,
        readCard: AppPalette.ink,
        unreadBorder: Color(0xFF1F5568),
        readBorder: AppPalette.outlineDark,
        iconWell: Color(0xFF12404F),
        iconWellRead: Color(0xFF1A3440),
        muted: AppPalette.mutedDark,
        skeleton: Color(0xFF1E3A47),
        newBadgeBackground: Color(0xFF12404F),
        newBadgeForeground: AppPalette.brandLight,
        dangerWell: Color(0xFF3D1E22),
        readOpacity: 0.6,
      ),
    );
  }

  static ThemeData _build(
    ColorScheme scheme,
    NoticeColors noticeColors, {
    required Color snackAction,
  }) {
    final radius = BorderRadius.circular(_spacing.radius);
    final base = ThemeData(colorScheme: scheme, useMaterial3: true);
    return base.copyWith(
      scaffoldBackgroundColor: scheme.surface,
      extensions: [_spacing, noticeColors],
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: base.textTheme.titleLarge?.copyWith(
          color: scheme.onSurface,
          fontWeight: FontWeight.w700,
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: radius),
      ),
      chipTheme: base.chipTheme.copyWith(
        showCheckmark: false,
        shape: const StadiumBorder(),
        side: BorderSide(color: scheme.outline),
        selectedColor: scheme.primary,
        backgroundColor: scheme.surface,
        labelStyle: base.textTheme.labelLarge?.copyWith(
          color: scheme.onSurface,
        ),
        secondaryLabelStyle: base.textTheme.labelLarge?.copyWith(
          color: scheme.onPrimary,
        ),
        padding: EdgeInsets.symmetric(horizontal: _spacing.xs),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        // Flat like the rest of the UI (and the wireframe): the dark fill
        // already separates it from the list.
        elevation: 0,
        backgroundColor: scheme.inverseSurface,
        contentTextStyle: base.textTheme.bodyMedium?.copyWith(
          color: scheme.onInverseSurface,
        ),
        actionTextColor: snackAction,
        shape: RoundedRectangleBorder(borderRadius: radius),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(shape: const StadiumBorder()),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: scheme.primary,
          textStyle: base.textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      badgeTheme: BadgeThemeData(
        backgroundColor: scheme.primary,
        textColor: scheme.onPrimary,
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(color: scheme.primary),
    );
  }
}
