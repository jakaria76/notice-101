import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'app_locales.dart';

/// Formats a timestamp the way the wireframe does:
/// "Just now", "12 min ago", "2 h ago", "Yesterday", "Mon", "30 Nov".
String formatRelativeTime(
  BuildContext context,
  DateTime time, {
  DateTime? now,
}) {
  final locale = context.locale;
  final current = now ?? DateTime.now();
  final local = time.toLocal();
  final dayGap = DateUtils.dateOnly(current)
      .difference(DateUtils.dateOnly(local))
      .inDays;
  final diff = current.difference(local);

  final String text;
  if (dayGap <= 0) {
    if (diff.inMinutes < 1) {
      text = context.tr('time.justNow');
    } else if (diff.inMinutes < 60) {
      text = context.tr('time.minutesAgo', args: ['${diff.inMinutes}']);
    } else {
      text = context.tr('time.hoursAgo', args: ['${diff.inHours}']);
    }
  } else if (dayGap == 1) {
    text = context.tr('time.yesterday');
  } else if (dayGap < 7) {
    text = context.tr('time.weekday.${local.weekday}');
  } else {
    text = context.tr(
      'time.date',
      namedArgs: {
        'day': '${local.day}',
        'month': context.tr('time.month.${local.month}'),
      },
    );
  }
  return localizeDigits(text, locale);
}
