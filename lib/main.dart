import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app.dart';
import 'core/l10n/app_locales.dart';
import 'features/notices/data/notice_data_providers.dart';
import 'features/notices/domain/notice_repository.dart';

/// Composition root: the only place that knows both the domain contract and
/// the data implementation, and plugs one into the other.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  runApp(
    EasyLocalization(
      supportedLocales: AppLocales.supported,
      path: AppLocales.path,
      fallbackLocale: AppLocales.en,
      child: ProviderScope(
        // Riverpod 3 retries failed providers automatically. We want a failed
        // load to stay on the error screen until the user taps Retry.
        retry: (_, _) => null,
        overrides: [
          noticeRepositoryProvider.overrideWith(
            (ref) => ref.watch(noticeRepositoryImplProvider),
          ),
        ],
        child: const NoticeApp(),
      ),
    ),
  );
}
