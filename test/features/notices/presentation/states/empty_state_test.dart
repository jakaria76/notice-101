// Brief, state 2 (Empty): with no notices in the mock response, the empty
// view appears ("No notices yet").
@Tags(['golden'])
library;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../helpers/notice_app_harness.dart';

void main() {
  setUpAll(NoticeAppHarness.init);

  testWidgets('an empty response shows the friendly empty view', (
    tester,
  ) async {
    final app = NoticeAppHarness()..emptyNextLoad = true;
    await app.pumpApp(tester);
    await app.advance(tester, const Duration(seconds: 5));

    expect(find.text('No notices yet'), findsOneWidget);
    expect(
      find.text('New notices from your school show up here'),
      findsOneWidget,
    );
    // Like the wireframe: just the title, no chips or "Mark all read".
    expect(find.text('Mark all read'), findsNothing);
    expect(find.byType(ChoiceChip), findsNothing);
    await expectLater(app.screen, matchesGoldenFile('goldens/2_empty.png'));
  });
}
