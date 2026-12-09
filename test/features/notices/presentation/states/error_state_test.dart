// Brief, state 3 (Error): internet off → error message with Retry; after
// reconnecting, Retry works.
@Tags(['golden'])
library;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_skeleton.dart';

import '../../../../helpers/notice_app_harness.dart';

void main() {
  setUpAll(NoticeAppHarness.init);

  testWidgets('offline shows Retry, and Retry works after reconnecting', (
    tester,
  ) async {
    final app = NoticeAppHarness()..online = false;
    await app.pumpApp(tester);
    await app.advance(tester, const Duration(seconds: 1));

    expect(find.text("Couldn't load notices"), findsOneWidget);
    expect(find.text('Check your connection and try again.'), findsOneWidget);
    final retry = find.widgetWithText(FilledButton, 'Retry');
    expect(retry, findsOneWidget);
    await expectLater(app.screen, matchesGoldenFile('goldens/3_error.png'));

    // Still offline: Retry goes back to the skeleton, then the error again.
    await tester.tap(retry);
    await app.advance(tester, Duration.zero);
    expect(find.byType(NoticeSkeletonList), findsOneWidget);
    await app.advance(tester, const Duration(seconds: 1));
    expect(find.text("Couldn't load notices"), findsOneWidget);

    // Reconnect, Retry: skeleton for 5 s, then the notices.
    app.online = true;
    await tester.tap(retry);
    await app.advance(tester, Duration.zero);
    expect(find.byType(NoticeSkeletonList), findsOneWidget);

    await app.advance(tester, const Duration(seconds: 5));
    expect(find.text("Couldn't load notices"), findsNothing);
    expect(find.text('Exam routine published'), findsOneWidget);
  });
}
