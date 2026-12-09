import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/notice.dart';
import 'notices_controller.dart';

part 'notice_view_state.g.dart';

/// The chips from the wireframe. General notices appear under All.
enum NoticeFilter { all, unread, exams, classes }

extension NoticeFilterX on NoticeFilter {
  String get labelKey => 'filters.$name';

  bool matches(Notice notice) => switch (this) {
    NoticeFilter.all => true,
    NoticeFilter.unread => !notice.isRead,
    NoticeFilter.exams => notice.category == NoticeCategory.exams,
    NoticeFilter.classes => notice.category == NoticeCategory.classes,
  };
}

@Riverpod(keepAlive: true)
class SelectedFilter extends _$SelectedFilter {
  @override
  NoticeFilter build() => NoticeFilter.all;

  void select(NoticeFilter filter) {
    if (filter == state) return;
    state = filter;
    ref.read(keptInUnreadViewProvider.notifier).clear();
  }
}

/// The one notice currently opened in place (null = all collapsed).
@Riverpod(keepAlive: true)
class ExpandedNotice extends _$ExpandedNotice {
  @override
  String? build() => null;

  void toggle(String id) => state = state == id ? null : id;

  void open(String id) => state = id;

  void collapse() => state = null;
}

/// Notices opened while the Unread filter is active. Opening marks them
/// read, but yanking them off the screen mid-read would be jarring, so they
/// stay until the filter changes or the list is refreshed.
@Riverpod(keepAlive: true)
class KeptInUnreadView extends _$KeptInUnreadView {
  @override
  Set<String> build() => const {};

  void keep(String id) => state = {...state, id};

  void clear() => state = const {};
}

@riverpod
List<Notice> visibleNotices(Ref ref) {
  final notices =
      ref.watch(noticesControllerProvider).value ?? const <Notice>[];
  final filter = ref.watch(selectedFilterProvider);
  final kept = ref.watch(keptInUnreadViewProvider);
  return [
    for (final n in notices)
      if (filter.matches(n) ||
          (filter == NoticeFilter.unread && kept.contains(n.id)))
        n,
  ];
}

@riverpod
int unreadCount(Ref ref) {
  final notices =
      ref.watch(noticesControllerProvider).value ?? const <Notice>[];
  return notices.where((n) => !n.isRead).length;
}
