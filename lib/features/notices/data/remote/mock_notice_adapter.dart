import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

import 'connectivity.dart';

/// Hooks that let the debug switches make the next call fail (once).
class MockFaults {
  const MockFaults({
    required this.takeFailNextLoad,
    required this.takeFailNextSave,
    required this.takeEmptyNextLoad,
  });

  const MockFaults.none()
    : takeFailNextLoad = _never,
      takeFailNextSave = _never,
      takeEmptyNextLoad = _never;

  final bool Function() takeFailNextLoad;
  final bool Function() takeFailNextSave;
  final bool Function() takeEmptyNextLoad;

  static bool _never() => false;
}

/// A fake server living inside Dio. Every request that would go over the
/// network is answered here from `assets/mock/notices.json`.
///
/// | Call                        | Returns                          |
/// |-----------------------------|----------------------------------|
/// | GET  /notices               | { server_time, notices: [...] }  |
/// | GET  /notices?filter=unread | same shape, only is_read: false  |
/// | POST /notices/{id}/read     | { id, is_read: true }            |
/// | POST /notices/{id}/unread   | { id, is_read: false } (bonus)   |
/// | POST /notices/read-all      | { updated: count }               |
///
/// Read flags are kept in memory, so after a successful save the next GET
/// returns the new state.
class MockNoticeAdapter implements HttpClientAdapter {
  MockNoticeAdapter({
    required this._loadSeed,
    this.faults = const MockFaults.none(),
    this.loadDelay = const Duration(seconds: 5),
    this.saveDelay = const Duration(milliseconds: 700),
    this.offlineDelay = const Duration(seconds: 1),
    Future<bool> Function()? isOnline,
    DateTime Function()? clock,
  }) : _isOnline = isOnline ?? deviceHasInternet,
       _clock = clock ?? DateTime.now;

  final Future<String> Function() _loadSeed;
  final Future<bool> Function() _isOnline;
  final DateTime Function() _clock;
  final MockFaults faults;

  /// A real request with no network fails fast. One second keeps the
  /// skeleton on screen long enough that Retry visibly "does something".
  final Duration offlineDelay;

  /// Brief: "answered after 5 sec delay" so the skeleton is clearly visible.
  final Duration loadDelay;

  /// Saves are optimistic in the UI, so a short delay is enough to see the
  /// rollback land a moment after the tap.
  final Duration saveDelay;

  List<Map<String, dynamic>>? _table;

  static final _readPath = RegExp(r'^/notices/([^/]+)/(read|unread)$');

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    // No internet → behave exactly like a real HTTP call would: a Dio
    // connection error, which becomes the error state (or a rollback).
    if (!await _isOnline()) {
      await Future<void>.delayed(offlineDelay);
      throw DioException.connectionError(
        requestOptions: options,
        reason: 'No internet connection',
      );
    }

    final table = await _seed();
    final path = options.uri.path;
    final method = options.method.toUpperCase();

    if (method == 'GET' && path == '/notices') {
      await Future<void>.delayed(loadDelay);
      if (faults.takeFailNextLoad()) {
        return _json(503, {'error': 'service_unavailable'});
      }

      final unreadOnly = options.uri.queryParameters['filter'] == 'unread';
      final notices = <Map<String, dynamic>>[
        // ── To see the EMPTY state, comment out the next line. ──
        ...table,
      ];
      final emptied = faults.takeEmptyNextLoad();
      return _json(200, {
        'server_time': _clock().toIso8601String(),
        'notices': emptied
            ? <Object>[]
            : [
                for (final n in notices)
                  if (!unreadOnly || n['is_read'] == false) Map.of(n),
              ],
      });
    }

    if (method == 'POST' && path == '/notices/read-all') {
      await Future<void>.delayed(saveDelay);
      if (faults.takeFailNextSave()) {
        return _json(500, {'error': 'save_failed'});
      }
      var updated = 0;
      for (final n in table) {
        if (n['is_read'] == false) {
          n['is_read'] = true;
          updated++;
        }
      }
      return _json(200, {'updated': updated});
    }

    final match = _readPath.firstMatch(path);
    if (method == 'POST' && match != null) {
      await Future<void>.delayed(saveDelay);
      if (faults.takeFailNextSave()) {
        return _json(500, {'error': 'save_failed'});
      }
      final id = match.group(1)!;
      final isRead = match.group(2) == 'read';
      final row = table.where((n) => n['id'] == id).firstOrNull;
      if (row == null) return _json(404, {'error': 'not_found'});
      row['is_read'] = isRead;
      return _json(200, {'id': id, 'is_read': isRead});
    }

    return _json(404, {'error': 'unknown_route', 'path': path});
  }

  /// Loads the JSON once and shifts every timestamp so the newest notices
  /// always look recent ("2 h ago") no matter when the demo is run.
  Future<List<Map<String, dynamic>>> _seed() async {
    final existing = _table;
    if (existing != null) return existing;

    final raw = jsonDecode(await _loadSeed()) as Map<String, dynamic>;
    final generatedAt = DateTime.parse(raw['generated_at'] as String);
    final shift = _clock().difference(generatedAt);
    final table = [
      for (final item in (raw['notices'] as List).cast<Map<String, dynamic>>())
        {
          ...item,
          'published_at': DateTime.parse(item['published_at'] as String)
              .add(shift)
              .toIso8601String(),
        },
    ];
    return _table = table;
  }

  ResponseBody _json(int status, Object body) => ResponseBody.fromString(
    jsonEncode(body),
    status,
    headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
    },
  );

  @override
  void close({bool force = false}) {}
}
