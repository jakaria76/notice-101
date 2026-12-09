import 'package:flutter/material.dart';

/// Spacing and shape tokens, exposed through the theme so no widget
/// hard-codes a magic number.
@immutable
class AppSpacing extends ThemeExtension<AppSpacing> {
  const AppSpacing({
    this.xxs = 2,
    this.xs = 4,
    this.sm = 8,
    this.md = 12,
    this.lg = 16,
    this.xl = 24,
    this.xxl = 40,
    this.radius = 14,
    this.iconWell = 40,
  });

  final double xxs;
  final double xs;
  final double sm;
  final double md;
  final double lg;
  final double xl;
  final double xxl;
  final double radius;
  final double iconWell;

  @override
  AppSpacing copyWith({double? radius}) =>
      AppSpacing(radius: radius ?? this.radius);

  @override
  AppSpacing lerp(AppSpacing? other, double t) => this;
}

/// Colours with a meaning specific to this app (read vs unread, skeletons).
@immutable
class NoticeColors extends ThemeExtension<NoticeColors> {
  const NoticeColors({
    required this.unreadCard,
    required this.readCard,
    required this.unreadBorder,
    required this.readBorder,
    required this.iconWell,
    required this.iconWellRead,
    required this.muted,
    required this.skeleton,
    required this.newBadgeBackground,
    required this.newBadgeForeground,
    required this.dangerWell,
    required this.readOpacity,
  });

  final Color unreadCard;
  final Color readCard;
  final Color unreadBorder;
  final Color readBorder;
  final Color iconWell;
  final Color iconWellRead;
  final Color muted;
  final Color skeleton;
  final Color newBadgeBackground;
  final Color newBadgeForeground;
  final Color dangerWell;

  /// Read notices fade back (brief: "read items fade back").
  final double readOpacity;

  @override
  NoticeColors copyWith({double? readOpacity}) => NoticeColors(
    unreadCard: unreadCard,
    readCard: readCard,
    unreadBorder: unreadBorder,
    readBorder: readBorder,
    iconWell: iconWell,
    iconWellRead: iconWellRead,
    muted: muted,
    skeleton: skeleton,
    newBadgeBackground: newBadgeBackground,
    newBadgeForeground: newBadgeForeground,
    dangerWell: dangerWell,
    readOpacity: readOpacity ?? this.readOpacity,
  );

  @override
  NoticeColors lerp(NoticeColors? other, double t) {
    if (other == null) return this;
    Color c(Color a, Color b) => Color.lerp(a, b, t)!;
    return NoticeColors(
      unreadCard: c(unreadCard, other.unreadCard),
      readCard: c(readCard, other.readCard),
      unreadBorder: c(unreadBorder, other.unreadBorder),
      readBorder: c(readBorder, other.readBorder),
      iconWell: c(iconWell, other.iconWell),
      iconWellRead: c(iconWellRead, other.iconWellRead),
      muted: c(muted, other.muted),
      skeleton: c(skeleton, other.skeleton),
      newBadgeBackground: c(newBadgeBackground, other.newBadgeBackground),
      newBadgeForeground: c(newBadgeForeground, other.newBadgeForeground),
      dangerWell: c(dangerWell, other.dangerWell),
      readOpacity: readOpacity + (other.readOpacity - readOpacity) * t,
    );
  }
}

extension ThemeTokensX on BuildContext {
  AppSpacing get spacing => Theme.of(this).extension<AppSpacing>()!;
  NoticeColors get noticeColors => Theme.of(this).extension<NoticeColors>()!;
}
