// Wireframe screen 2, "Notice opened (in place)": tapping a notice expands
// it right there (no detail screen) and marks it read straight away; the
// unread badge counts down at once.
@Tags(['golden'])
library;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_card.dart';

import '../../../../helpers/notice_app_harness.dart';

const _title = 'Exam routine published';
const _body =
    'The routine for the half-yearly exams is out. '
    'Check your subject dates and rooms.';

void main() {
  setUpAll(NoticeAppHarness.init);

  testWidgets('tap opens in place and marks read instantly', (tester) async {
    final app = NoticeAppHarness();
    await app.pumpLoadedList(tester);
    expect(find.text(_body), findsNothing);
    final routesBefore = find.byType(Scaffold).evaluate().length;

    await tester.tap(find.text(_title));
    // One frame: no waiting for the 0.7 s save.
    await tester.pump();

    // Read straight away (optimistic): "New" gone, badge 6 → 5.
    expect(app.newLabelOn(_title), findsNothing);
    expect(app.unreadBadge(5), findsOneWidget);

    // Opened in place: body in the same card, still on the same screen.
    await app.advance(tester, Duration.zero);
    expect(
      find.descendant(of: app.card(_title), matching: find.text(_body)),
      findsOneWidget,
    );
    expect(tester.widget<NoticeCard>(app.card(_title)).expanded, isTrue);
    expect(find.byType(Scaffold).evaluate().length, routesBefore);
    // The other notices are still there.
    expect(find.text('New live class added'), findsOneWidget);

    // The save lands; it stays read and open, no snackbar.
    await app.advance(tester, const Duration(seconds: 1));
    expect(app.newLabelOn(_title), findsNothing);
    expect(find.text(_body), findsOneWidget);
    expect(find.byType(SnackBar), findsNothing);
    await app.screenshot(tester, 'goldens/2_notice_opened.png');

    // Tapping again closes it; it stays read.
    await tester.tap(find.text(_title));
    await app.advance(tester, Duration.zero);
    expect(find.text(_body), findsNothing);
    expect(app.newLabelOn(_title), findsNothing);
    expect(app.unreadBadge(5), findsOneWidget);
  });
}
