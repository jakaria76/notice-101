// Wireframe screen 3, "Save failed (rollback)": when marking as read fails,
// the notice goes back to unread (closed, "New" back, badge restored) and a
// snackbar "Couldn't mark as read · RETRY" appears. No raw error.
@Tags(['golden'])
library;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../helpers/notice_app_harness.dart';

const _title = 'Exam routine published';
const _body =
    'The routine for the half-yearly exams is out. '
    'Check your subject dates and rooms.';

void main() {
  setUpAll(NoticeAppHarness.init);

  testWidgets('failed save rolls back kindly and RETRY works', (tester) async {
    final app = NoticeAppHarness();
    await app.pumpLoadedList(tester);
    app.failNextSave = true;

    // Tap: optimistic open + read.
    await tester.tap(find.text(_title));
    await tester.pump();
    expect(app.newLabelOn(_title), findsNothing);
    expect(app.unreadBadge(5), findsOneWidget);

    // Double tap while the save is in flight must not send a second save
    // (the second tap just closes the card).
    await tester.tap(find.text(_title));
    await tester.pump();

    // The save fails (0.7 s): everything rolls back.
    await app.advance(tester, const Duration(milliseconds: 800));
    expect(app.newLabelOn(_title), findsOneWidget, reason: 'unread again');
    expect(app.unreadBadge(6), findsOneWidget, reason: 'badge restored');
    expect(find.text(_body), findsNothing, reason: 'card closed again');

    // Kind message with RETRY; no technical text anywhere.
    expect(find.text("Couldn't mark as read"), findsOneWidget);
    expect(find.widgetWithText(SnackBarAction, 'RETRY'), findsOneWidget);
    expect(find.textContaining('Exception'), findsNothing);
    expect(find.textContaining('500'), findsNothing);
    await app.screenshot(tester, 'goldens/3_save_failed.png');

    // RETRY repeats the tap: opens it and marks it read, this time for good.
    await tester.tap(find.widgetWithText(SnackBarAction, 'RETRY'));
    await tester.pump();
    expect(app.newLabelOn(_title), findsNothing);
    expect(app.unreadBadge(5), findsOneWidget);

    await app.advance(tester, const Duration(seconds: 1));
    expect(find.text(_body), findsOneWidget);
    expect(app.newLabelOn(_title), findsNothing);
    expect(find.text("Couldn't mark as read"), findsNothing);
  });
}
