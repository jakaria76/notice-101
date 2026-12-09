import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'notice.dart';

part 'notice_repository.g.dart';

/// The only door the presentation layer has to notices.
abstract interface class NoticeRepository {
  /// All notices, newest first, with locally saved read flags applied.
  Future<List<Notice>> fetchNotices();

  Future<void> markRead(String id);

  Future<void> markUnread(String id);

  /// Returns how many notices the server changed.
  Future<int> markAllRead();
}

/// Thrown by repositories. Carries a technical message for logs only;
/// the UI never shows it (brief: "No raw error").
class NoticeException implements Exception {
  const NoticeException(this.debugMessage);

  final String debugMessage;

  @override
  String toString() => 'NoticeException: $debugMessage';
}

/// Declared in the domain so screens can depend on it without knowing the
/// data layer. `main.dart` overrides it with the real implementation.
@Riverpod(keepAlive: true)
NoticeRepository noticeRepository(Ref ref) => throw UnimplementedError(
  'noticeRepositoryProvider must be overridden in main.dart',
);
