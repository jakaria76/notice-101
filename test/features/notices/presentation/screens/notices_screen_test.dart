// Wireframe screen 1, "Notices": chips, Mark all read, unread cards that
// stand out (New + bold), read cards that fade back.
//
// Update the screenshots after a UI change:
//   flutter test test/features/notices/presentation/screens --update-goldens
@Tags(['golden'])
library;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../helpers/notice_app_harness.dart';

void main() {
  setUpAll(NoticeAppHarness.init);

  testWidgets('list with chips, unread badge, New on unread only', (
    tester,
  ) async {
    final app = NoticeAppHarness();
    await app.pumpLoadedList(tester);

    // Header and the wireframe's four chips.
    expect(find.text('Notices'), findsOneWidget);
    expect(find.text('Mark all read'), findsOneWidget);
    for (final chip in ['All', 'Unread', 'Exams', 'Classes']) {
      expect(find.widgetWithText(ChoiceChip, chip), findsOneWidget);
    }
    expect(app.unreadBadge(6), findsOneWidget);

    // Unread: "New". Read: no "New" (and faded).
    expect(app.newLabelOn('Exam routine published'), findsOneWidget);
    expect(app.newLabelOn('New live class added'), findsOneWidget);
    expect(app.newLabelOn('Holiday notice'), findsNothing);
    expect(app.newLabelOn('Fee reminder'), findsNothing);
    final fadedRead = tester.widget<AnimatedOpacity>(
      find
          .descendant(
            of: app.card('Holiday notice'),
            matching: find.byType(AnimatedOpacity),
          )
          .first,
    );
    expect(fadedRead.opacity, lessThan(1));

    await app.screenshot(tester, 'goldens/1_notices.png');
  });
}
