// Brief, state 1 (Loading): skeleton placeholders, mock API with a 5 s
// delay, skeleton stays visible for those 5 seconds.
//
// Update the screenshots after a UI change:
//   flutter test test/features/notices/presentation/states --update-goldens
@Tags(['golden'])
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_skeleton.dart';

import '../../../../helpers/notice_app_harness.dart';

void main() {
  setUpAll(NoticeAppHarness.init);

  testWidgets('skeleton stays for the full 5 s, then the list appears', (
    tester,
  ) async {
    final app = NoticeAppHarness();
    await app.pumpApp(tester);
    await app.advance(tester, Duration.zero);

    expect(find.byType(NoticeSkeletonList), findsOneWidget);
    expect(find.text('Notices'), findsOneWidget);
    expect(find.text('Mark all read'), findsNothing);
    await expectLater(app.screen, matchesGoldenFile('goldens/1_loading.png'));

    // Still loading just before the 5 s mark…
    await tester.pump(const Duration(milliseconds: 4300));
    expect(find.byType(NoticeSkeletonList), findsOneWidget);

    // …and the list once the mock answers.
    await app.advance(tester, const Duration(milliseconds: 400));
    expect(find.byType(NoticeSkeletonList), findsNothing);
    expect(find.text('Exam routine published'), findsOneWidget);
    expect(find.text('Mark all read'), findsOneWidget);
    await expectLater(app.screen, matchesGoldenFile('goldens/0_notices.png'));
  });
}
