import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../domain/notice.dart';
import '../domain/notice_repository.dart';
import 'dto/notice_dto.dart';
import 'local/read_state_store.dart';
import 'remote/notice_api.dart';

class NoticeRepositoryImpl implements NoticeRepository {
  NoticeRepositoryImpl({required this._api, required this._store});

  final NoticeApi _api;
  final ReadStateStore _store;

  /// Ids from the last successful fetch, so "mark all read" can be
  /// mirrored into local storage.
  List<String> _knownIds = const [];

  @override
  Future<List<Notice>> fetchNotices() => _guard(() async {
    final response = await _api.getNotices();
    final overrides = await _safeLoad();
    final notices = [
      for (final dto in response.notices)
        dto.toDomain(isReadOverride: overrides[dto.id]),
    ]..sort((a, b) => b.publishedAt.compareTo(a.publishedAt));
    _knownIds = [for (final n in notices) n.id];
    return notices;
  });

  @override
  Future<void> markRead(String id) => _guard(() async {
    await _api.markRead(id);
    await _safeSave({id: true});
  });

  @override
  Future<void> markUnread(String id) => _guard(() async {
    await _api.markUnread(id);
    await _safeSave({id: false});
  });

  @override
  Future<int> markAllRead() => _guard(() async {
    final result = await _api.markAllRead();
    await _safeSave({for (final id in _knownIds) id: true});
    return result.updated;
  });

  /// Converts transport errors into the domain's single exception type.
  Future<T> _guard<T>(Future<T> Function() call) async {
    try {
      return await call();
    } on DioException catch (e) {
      throw NoticeException(
        '${e.type.name} ${e.response?.statusCode ?? ''} ${e.requestOptions.path}',
      );
    } on NoticeException {
      rethrow;
    } catch (e) {
      throw NoticeException(e.toString());
    }
  }

  // The server is the source of truth; local storage is a best-effort cache.
  // If the cache fails we still report the save as successful.
  Future<Map<String, bool>> _safeLoad() async {
    try {
      return await _store.load();
    } catch (e) {
      debugPrint('ReadStateStore.load failed: $e');
      return const {};
    }
  }

  Future<void> _safeSave(Map<String, bool> changes) async {
    try {
      await _store.save(changes);
    } catch (e) {
      debugPrint('ReadStateStore.save failed: $e');
    }
  }
}
