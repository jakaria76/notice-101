import 'package:flutter/widgets.dart';

abstract final class AppLocales {
  static const en = Locale('en');
  static const bn = Locale('bn');
  static const supported = [en, bn];
  static const path = 'assets/translations';
}

const _banglaDigits = ['০', '১', '২', '৩', '৪', '৫', '৬', '৭', '৮', '৯'];

/// easy_localization translates words, not numerals. Bangla readers expect
/// Bangla digits, so numbers we format ourselves go through this.
String localizeDigits(String input, Locale locale) {
  if (locale.languageCode != 'bn') return input;
  final buffer = StringBuffer();
  for (final unit in input.codeUnits) {
    final digit = unit - 0x30;
    buffer.write(
      digit >= 0 && digit <= 9
          ? _banglaDigits[digit]
          : String.fromCharCode(unit),
    );
  }
  return buffer.toString();
}
