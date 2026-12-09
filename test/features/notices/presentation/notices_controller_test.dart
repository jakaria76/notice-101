import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/features/notices/domain/notice.dart';
import 'package:notice_101/features/notices/domain/notice_repository.dart';
import 'package:notice_101/features/notices/presentation/controllers/notice_view_state.dart';
import 'package:notice_101/features/notices/presentation/controllers/notices_controller.dart';

/// A repository whose saves stay pending until the test completes them.
class FakeNoticeRepository implements NoticeRepository {
  FakeNoticeRepository(this.notices);

  List<Notice> notices;
  final saves = <Completer<void>>[];
  int saveCalls = 0;

  bool failNextFetch = false;

  @override
  Future<List<Notice>> fetchNotices() async {
    if (failNextFetch) {
      failNextFetch = false;
      throw const NoticeException('offline');
    }
    return notices;
  }

  Future<void> _save() {
    saveCalls++;
    final completer = Completer<void>();
    saves.add(completer);
    return completer.future;
  }

  @override
  Future<void> markRead(String id) => _save();

  @override
  Future<void> markUnread(String id) => _save();

  @override
  Future<int> markAllRead() async {
    await _save();
    return 0;
  }
}

Notice notice(
  String id, {
  bool isRead = false,
  NoticeCategory category = NoticeCategory.general,
}) => Notice(
  id: id,
  category: category,
  titleEn: id,
  titleBn: id,
  bodyEn: 'body',
  bodyBn: 'body',
  publishedAt: DateTime(2026),
  isRead: isRead,
);

void main() {
  late FakeNoticeRepository repository;
  late ProviderContainer container;

  bool isRead(String id) => container
      .read(noticesControllerProvider)
      .value!
      .firstWhere((n) => n.id == id)
      .isRead;

  setUp(() async {
    repository = FakeNoticeRepository([
      notice('a'),
      notice('b'),
      notice('c', isRead: true, category: NoticeCategory.exams),
    ]);
    container = ProviderContainer(
      overrides: [noticeRepositoryProvider.overrideWithValue(repository)],
      retry: (_, _) => null,
    );
    addTearDown(container.dispose);
    await container.read(noticesControllerProvider.future);
  });

  test(
    'mark read is optimistic: the flag flips before the save answers',
    () async {
      final pending = container
          .read(noticesControllerProvider.notifier)
          .markRead('a');
      expect(isRead('a'), isTrue);
      expect(container.read(unreadCountProvider), 1);

      repository.saves.single.complete();
      expect(await pending, SaveResult.saved);
      expect(isRead('a'), isTrue);
    },
  );

  test('a failed save rolls back only that notice', () async {
    final controller = container.read(noticesControllerProvider.notifier);
    final pending = controller.markRead('a');
    expect(isRead('a'), isTrue);

    repository.saves.single.completeError(const NoticeException('boom'));
    expect(await pending, SaveResult.failed);
    expect(isRead('a'), isFalse);
    expect(isRead('c'), isTrue);
    expect(container.read(unreadCountProvider), 2);
  });

  test('double tap sends only one save', () async {
    final controller = container.read(noticesControllerProvider.notifier);
    final first = controller.markRead('a');
    final second = controller.markRead('a');

    expect(await second, SaveResult.ignored);
    expect(repository.saveCalls, 1);
    repository.saves.single.complete();
    expect(await first, SaveResult.saved);
  });

  test(
    'mark all read flips everything, and a failure restores the unread ones',
    () async {
      final controller = container.read(noticesControllerProvider.notifier);
      final pending = controller.markAllRead();
      expect(container.read(unreadCountProvider), 0);

      // A second "mark all" while the first is in flight is ignored.
      expect(await controller.markAllRead(), SaveResult.ignored);

      repository.saves.single.completeError(const NoticeException('boom'));
      expect(await pending, SaveResult.failed);
      expect(isRead('a'), isFalse);
      expect(isRead('b'), isFalse);
      expect(
        isRead('c'),
        isTrue,
        reason: 'was already read, must not be rolled back to unread',
      );
    },
  );

  test(
    'a notice opened in the Unread view stays visible until the filter changes',
    () async {
      container
          .read(selectedFilterProvider.notifier)
          .select(NoticeFilter.unread);
      container.read(keptInUnreadViewProvider.notifier).keep('a');
      final pending = container
          .read(noticesControllerProvider.notifier)
          .markRead('a');
      repository.saves.single.complete();
      await pending;

      expect(container.read(visibleNoticesProvider).map((n) => n.id), [
        'a',
        'b',
      ]);

      container.read(selectedFilterProvider.notifier).select(NoticeFilter.all);
      container
          .read(selectedFilterProvider.notifier)
          .select(NoticeFilter.unread);
      expect(container.read(visibleNoticesProvider).map((n) => n.id), ['b']);
    },
  );

  test(
    'reload drops the old list so the skeleton shows, then loads again',
    () async {
      final controller = container.read(noticesControllerProvider.notifier);
      final pending = controller.reload();
      final during = container.read(noticesControllerProvider);
      expect(during.isLoading, isTrue, reason: 'the screen shows the skeleton');

      // Saves are ignored while the skeleton is up.
      expect(await controller.markRead('a'), SaveResult.ignored);

      await pending;
      final after = container.read(noticesControllerProvider);
      expect(after.isLoading, isFalse);
      expect(after.value, hasLength(3));
    },
  );

  test('a failed reload ends in the error state, Retry recovers', () async {
    final controller = container.read(noticesControllerProvider.notifier);
    repository.failNextFetch = true;
    await controller.reload();
    expect(container.read(noticesControllerProvider).hasError, isTrue);

    await controller.reload();
    expect(container.read(noticesControllerProvider).hasError, isFalse);
  });

  test('a failed pull-to-refresh keeps the list on screen', () async {
    repository.failNextFetch = true;
    final ok = await container
        .read(noticesControllerProvider.notifier)
        .refresh();
    expect(ok, isFalse);
    final state = container.read(noticesControllerProvider);
    expect(state.hasError, isFalse);
    expect(state.value, hasLength(3));
  });

  test('category filter shows only that category', () {
    container.read(selectedFilterProvider.notifier).select(NoticeFilter.exams);
    expect(container.read(visibleNoticesProvider).map((n) => n.id), ['c']);
  });
}
