import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/features/notices/data/local/read_state_store.dart';
import 'package:notice_101/features/notices/data/notice_repository_impl.dart';
import 'package:notice_101/features/notices/data/remote/mock_notice_adapter.dart';
import 'package:notice_101/features/notices/data/remote/notice_api.dart';
import 'package:notice_101/features/notices/domain/notice_repository.dart';

void main() {
  var online = true;
  late bool failLoad;
  late bool failSave;
  late NoticeApi api;
  late InMemoryReadStateStore store;
  late NoticeRepositoryImpl repository;

  bool take(bool Function() get, void Function() reset) {
    final value = get();
    if (value) reset();
    return value;
  }

  setUp(() {
    online = true;
    failLoad = false;
    failSave = false;
    final dio = Dio(BaseOptions(baseUrl: 'https://mock.test'))
      ..httpClientAdapter = MockNoticeAdapter(
        loadSeed: () => File('assets/mock/notices.json').readAsString(),
        loadDelay: Duration.zero,
        isOnline: () async => online,
        saveDelay: Duration.zero,
        faults: MockFaults(
          takeFailNextLoad: () => take(() => failLoad, () => failLoad = false),
          takeFailNextSave: () => take(() => failSave, () => failSave = false),
          takeEmptyNextLoad: () => false,
        ),
      );
    api = NoticeApi(dio);
    store = InMemoryReadStateStore();
    repository = NoticeRepositoryImpl(api: api, store: store);
  });

  test('GET /notices returns all 12 notices with server_time', () async {
    final response = await api.getNotices();
    expect(response.notices, hasLength(12));
    expect(response.notices.map((n) => n.id).toSet(), hasLength(12));
  });

  test('GET /notices?filter=unread returns only unread notices', () async {
    final response = await api.getNotices(unreadOnly: true);
    expect(response.notices, isNotEmpty);
    expect(response.notices.every((n) => !n.isRead), isTrue);
  });

  test('a successful read is returned by the next GET', () async {
    final result = await api.markRead('n_001');
    expect(result.isRead, isTrue);
    final again = await api.getNotices();
    expect(again.notices.firstWhere((n) => n.id == 'n_001').isRead, isTrue);
  });

  test('read-all reports how many notices changed', () async {
    final unread = (await api.getNotices(unreadOnly: true)).notices.length;
    expect((await api.markAllRead()).updated, unread);
    expect((await api.getNotices(unreadOnly: true)).notices, isEmpty);
  });

  test('debug switch fails the next load exactly once', () async {
    failLoad = true;
    await expectLater(
      repository.fetchNotices(),
      throwsA(isA<NoticeException>()),
    );
    expect(await repository.fetchNotices(), hasLength(12));
  });

  test(
    'a failed save changes nothing on the server or in local storage',
    () async {
      failSave = true;
      await expectLater(
        repository.markRead('n_001'),
        throwsA(isA<NoticeException>()),
      );
      final notices = await repository.fetchNotices();
      expect(notices.firstWhere((n) => n.id == 'n_001').isRead, isFalse);
      expect(store.values, isEmpty);
    },
  );

  test(
    'read flags saved locally win over a fresh (restarted) server',
    () async {
      await repository.markRead('n_001');
      expect(store.values, {'n_001': true});

      // Simulate an app restart: a new mock server with the original seed,
      // but the same local storage.
      final restarted = Dio(BaseOptions(baseUrl: 'https://mock.test'))
        ..httpClientAdapter = MockNoticeAdapter(
          loadSeed: () => File('assets/mock/notices.json').readAsString(),
          loadDelay: Duration.zero,
          isOnline: () async => online,
        );
      final afterRestart = NoticeRepositoryImpl(
        api: NoticeApi(restarted),
        store: store,
      );
      final notices = await afterRestart.fetchNotices();
      expect(notices.firstWhere((n) => n.id == 'n_001').isRead, isTrue);
    },
  );

  test(
    'offline: load fails like a real network error, then recovers',
    () async {
      online = false;
      await expectLater(
        repository.fetchNotices(),
        throwsA(isA<NoticeException>()),
      );
      online = true;
      expect(await repository.fetchNotices(), hasLength(12));
    },
  );

  test('offline: a save fails, so the UI can roll it back', () async {
    online = false;
    await expectLater(
      repository.markRead('n_001'),
      throwsA(isA<NoticeException>()),
    );
    expect(store.values, isEmpty);
  });

  test('notices come back newest first', () async {
    final notices = await repository.fetchNotices();
    for (var i = 1; i < notices.length; i++) {
      expect(
        notices[i - 1].publishedAt.isBefore(notices[i].publishedAt),
        isFalse,
      );
    }
  });
}
