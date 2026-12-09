import 'dart:io';

import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/app.dart';
import 'package:notice_101/core/l10n/app_locales.dart';
import 'package:notice_101/features/notices/data/local/read_state_store.dart';
import 'package:notice_101/features/notices/data/notice_repository_impl.dart';
import 'package:notice_101/features/notices/data/remote/mock_notice_adapter.dart';
import 'package:notice_101/features/notices/data/remote/notice_api.dart';
import 'package:notice_101/features/notices/domain/notice_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Runs the real app (real screen, real repository, real mock API with its
/// 5 s delay) inside a widget test, with switches for going offline and for
/// an empty response.
///
/// Use one harness per test FILE: go_router's first route never resolves in
/// a second `testWidgets` of the same file (fake-async quirk), and each test
/// file gets a fresh isolate.
class NoticeAppHarness {
  /// Flip to false to simulate "internet turned off".
  bool online = true;

  /// The next GET /notices returns `notices: []`.
  bool emptyNextLoad = false;

  static late String _seed;

  /// Call from `setUpAll`.
  static Future<void> init() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
    await EasyLocalization.ensureInitialized();
    await _loadRealFonts();
    // Read with real IO up front; inside a test, fake time would race it.
    _seed = await File('assets/mock/notices.json').readAsString();
  }

  /// The whole phone screen, for screenshots.
  Finder get screen => find.byType(MaterialApp);

  Future<void> pumpApp(WidgetTester tester) async {
    tester.view
      ..physicalSize = const Size(390, 844) * 2
      ..devicePixelRatio = 2;
    addTearDown(tester.view.reset);

    final adapter = MockNoticeAdapter(
      loadSeed: () async => _seed,
      isOnline: () async => online,
      faults: MockFaults(
        takeFailNextLoad: () => false,
        takeFailNextSave: () => false,
        takeEmptyNextLoad: () {
          final value = emptyNextLoad;
          emptyNextLoad = false;
          return value;
        },
      ),
    );
    final repository = NoticeRepositoryImpl(
      api: NoticeApi(
        Dio(BaseOptions(baseUrl: 'https://mock.test'))
          ..httpClientAdapter = adapter,
      ),
      store: InMemoryReadStateStore(),
    );

    await tester.pumpWidget(
      EasyLocalization(
        supportedLocales: AppLocales.supported,
        path: AppLocales.path,
        fallbackLocale: AppLocales.en,
        startLocale: AppLocales.en,
        saveLocale: false,
        child: ProviderScope(
          retry: (_, _) => null,
          overrides: [noticeRepositoryProvider.overrideWithValue(repository)],
          child: const NoticeApp(),
        ),
      ),
    );

    // easy_localization shows a blank widget until its JSON is loaded, and
    // go_router resolves the first route asynchronously: wait for the page.
    for (var i = 0; i < 100 && find.byType(Scaffold).evaluate().isEmpty; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await tester.pump(const Duration(milliseconds: 20));
    }
    expect(find.byType(Scaffold), findsOneWidget);
  }

  /// Advances fake time by [duration], then a few more frames so the
  /// AnimatedSwitcher between states finishes its fade.
  Future<void> advance(WidgetTester tester, Duration duration) async {
    await tester.pump(duration);
    for (var i = 0; i < 4; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }
}

/// Widget tests draw text with a placeholder font (black boxes). Load the
/// real Roboto and Material Icons that ship with the Flutter SDK so the
/// screenshots are readable.
Future<void> _loadRealFonts() async {
  final root =
      Platform.environment['FLUTTER_ROOT'] ??
      Platform.resolvedExecutable.split(RegExp(r'[\\/]bin[\\/]cache[\\/]'))[0];
  final dir = '$root/bin/cache/artifacts/material_fonts';

  Future<ByteData> read(String file) async =>
      ByteData.sublistView(await File('$dir/$file').readAsBytes());

  final roboto = FontLoader('Roboto');
  for (final weight in ['regular', 'medium', 'bold']) {
    roboto.addFont(read('roboto-$weight.ttf'));
  }
  await roboto.load();
  await (FontLoader(
    'MaterialIcons',
  )..addFont(read('materialicons-regular.otf'))).load();
}
