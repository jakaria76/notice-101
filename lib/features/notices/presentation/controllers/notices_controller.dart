import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/notice.dart';
import '../../domain/notice_repository.dart';

part 'notices_controller.g.dart';

/// Outcome of a read/unread save, so the UI knows which snackbar to show.
enum SaveResult {
  /// The server confirmed the change.
  saved,

  /// The server refused; the optimistic change was rolled back.
  failed,

  /// Nothing to do (already in that state, or the same save is in flight).
  ignored,
}

/// Owns the list of notices and every change to their read state.
///
/// Read changes are optimistic: the UI flips first, the save runs after, and
/// only the notices touched by a failed save are flipped back.
@Riverpod(keepAlive: true)
class NoticesController extends _$NoticesController {
  /// Saves currently in flight: id → the value we are trying to save.
  /// Guards against double taps and keeps refreshes from undoing them.
  final Map<String, bool> _inFlight = {};
  bool _markAllInFlight = false;

  NoticeRepository get _repository => ref.read(noticeRepositoryProvider);

  @override
  Future<List<Notice>> build() =>
      ref.watch(noticeRepositoryProvider).fetchNotices();

  /// Full reload: drops the current list and shows the skeleton again.
  /// Used by Retry on the error screen and by the debug "reload" action.
  Future<void> reload() async {
    state = const AsyncLoading<List<Notice>>();
    final result = await AsyncValue.guard(_repository.fetchNotices);
    if (!ref.mounted) return;
    state = result.whenData(_withInFlight);
  }

  /// Pull-to-refresh. Keeps the current list visible while loading; if the
  /// refresh fails and there is a list on screen, it stays (returns false).
  Future<bool> refresh() async {
    final hadData = state.hasValue;
    try {
      final fresh = await _repository.fetchNotices();
      state = AsyncData(_withInFlight(fresh));
      return true;
    } catch (error, stack) {
      if (!hadData) state = AsyncError(error, stack);
      return false;
    }
  }

  Future<SaveResult> markRead(String id) => _setRead(id, true);

  Future<SaveResult> markUnread(String id) => _setRead(id, false);

  Future<SaveResult> _setRead(String id, bool read) async {
    final notice = _find(id);
    if (notice == null || notice.isRead == read) return SaveResult.ignored;
    if (_inFlight.containsKey(id) || _markAllInFlight) {
      return SaveResult.ignored;
    }

    _inFlight[id] = read;
    _patch({id: read});
    try {
      read ? await _repository.markRead(id) : await _repository.markUnread(id);
      return SaveResult.saved;
    } catch (_) {
      _patch({id: !read});
      return SaveResult.failed;
    } finally {
      _inFlight.remove(id);
    }
  }

  Future<SaveResult> markAllRead() async {
    final notices = _shown;
    if (notices == null || _markAllInFlight || _inFlight.isNotEmpty) {
      return SaveResult.ignored;
    }
    final unreadIds = [
      for (final n in notices)
        if (!n.isRead) n.id,
    ];
    if (unreadIds.isEmpty) return SaveResult.ignored;

    _markAllInFlight = true;
    _patch({for (final id in unreadIds) id: true});
    try {
      await _repository.markAllRead();
      return SaveResult.saved;
    } catch (_) {
      // Roll back only what this action changed.
      _patch({for (final id in unreadIds) id: false});
      return SaveResult.failed;
    } finally {
      _markAllInFlight = false;
    }
  }

  /// The list the user is looking at, or null while a full reload or an
  /// error screen is showing (Riverpod keeps a stale value in those states).
  List<Notice>? get _shown =>
      state.isLoading || state.hasError ? null : state.value;

  Notice? _find(String id) {
    for (final n in _shown ?? const <Notice>[]) {
      if (n.id == id) return n;
    }
    return null;
  }

  void _patch(Map<String, bool> changes) {
    if (!ref.mounted) return;
    final notices = _shown;
    // A save answering during a full reload must not resurrect the old list;
    // the reload brings the server's truth anyway.
    if (notices == null) return;
    state = AsyncData([
      for (final n in notices)
        changes.containsKey(n.id) ? n.copyWith(isRead: changes[n.id]!) : n,
    ]);
  }

  List<Notice> _withInFlight(List<Notice> notices) => [
    for (final n in notices)
      _inFlight.containsKey(n.id) ? n.copyWith(isRead: _inFlight[n.id]!) : n,
  ];
}
