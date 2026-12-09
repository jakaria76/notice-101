import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Remembers read flags the user changed, so they survive an app restart
/// even though the mock server forgets everything when the app is killed.
abstract interface class ReadStateStore {
  /// id → isRead, only for notices the user has changed.
  Future<Map<String, bool>> load();

  Future<void> save(Map<String, bool> changes);
}

class SharedPrefsReadStateStore implements ReadStateStore {
  SharedPrefsReadStateStore(this._prefs);

  static const _key = 'notices.read_overrides.v1';

  final SharedPreferencesAsync _prefs;

  @override
  Future<Map<String, bool>> load() async {
    final raw = await _prefs.getString(_key);
    if (raw == null) return {};
    try {
      return (jsonDecode(raw) as Map<String, dynamic>).map(
        (k, v) => MapEntry(k, v as bool),
      );
    } on FormatException {
      return {}; // Corrupt cache is not worth crashing over; the server wins.
    }
  }

  @override
  Future<void> save(Map<String, bool> changes) async {
    final current = await load();
    await _prefs.setString(_key, jsonEncode({...current, ...changes}));
  }
}

/// In-memory version used by tests.
class InMemoryReadStateStore implements ReadStateStore {
  final Map<String, bool> values = {};

  @override
  Future<Map<String, bool>> load() async => Map.of(values);

  @override
  Future<void> save(Map<String, bool> changes) async => values.addAll(changes);
}
