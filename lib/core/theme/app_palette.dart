import 'package:flutter/material.dart';

/// Raw brand colours from the brief. Only the theme files read these;
/// widgets always go through `Theme.of(context)` so light/dark both work.
abstract final class AppPalette {
  /// Primary brand cyan (#0891B2).
  static const brand = Color(0xFF0891B2);

  /// Soft cyan mist, used for tinted surfaces and icon wells (#E6F6FA).
  static const mist = Color(0xFFE6F6FA);

  /// Deep ink, used for text in light mode and surfaces in dark mode (#0F2530).
  static const ink = Color(0xFF0F2530);

  /// Danger red, used for error states (#E5484D).
  static const danger = Color(0xFFE5484D);

  /// RETRY on the dark snackbar, as in the wireframe (warm, stands out from
  /// the calm cyan UI so the one action you can take is obvious).
  static const retryAmber = Color(0xFFF5A524);

  /// Darker amber for dark mode, where the snackbar itself is light.
  static const retryAmberDark = Color(0xFF9A5B00);

  // Derived tones (kept in the same hue family as the brief's palette).
  static const brandLight = Color(0xFF5CCDE6);
  static const inkDeep = Color(0xFF09171E);
  static const inkRaised = Color(0xFF15313E);
  static const outlineLight = Color(0xFFDCE5EA);
  static const outlineDark = Color(0xFF24414E);
  static const mutedLight = Color(0xFF5D7280);
  static const mutedDark = Color(0xFF9DB3BE);
  static const canvasLight = Color(0xFFF6F9FA);
}
