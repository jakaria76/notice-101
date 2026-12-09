import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../domain/notice.dart';
import 'controllers/notice_view_state.dart';
import 'controllers/notices_controller.dart';

/// User intents that need both state changes and feedback (snackbars).
///
/// They capture the [ProviderContainer] and [ScaffoldMessengerState] up front
/// instead of a widget's `ref`/`context`, because the card that started the
/// action may be gone by the time the save answers (e.g. filtered out).
abstract final class NoticeActions {
  /// Tap on a card: open/close it in place; opening an unread one marks it read.
  static Future<void> toggleOpen(BuildContext context, Notice notice) async {
    final container = ProviderScope.containerOf(context, listen: false);
    final messenger = ScaffoldMessenger.of(context);
    final wasOpen = container.read(expandedNoticeProvider) == notice.id;

    if (wasOpen) {
      container.read(expandedNoticeProvider.notifier).collapse();
      return;
    }
    if (notice.isRead) {
      container.read(expandedNoticeProvider.notifier).open(notice.id);
      return;
    }
    await _openAndMarkRead(container, messenger, notice.id);
  }

  /// Opens an unread notice and marks it read (optimistically).
  ///
  /// If the save fails, everything goes back to how it was before the tap
  /// (wireframe "Save failed"): the card closes, "New" returns, and a
  /// snackbar offers RETRY, which simply repeats the tap.
  static Future<void> _openAndMarkRead(
    ProviderContainer container,
    ScaffoldMessengerState messenger,
    String id,
  ) async {
    container.read(expandedNoticeProvider.notifier).open(id);
    if (container.read(selectedFilterProvider) == NoticeFilter.unread) {
      container.read(keptInUnreadViewProvider.notifier).keep(id);
    }

    final result = await container
        .read(noticesControllerProvider.notifier)
        .markRead(id);
    if (result != SaveResult.failed) return;

    // Close it only if the user hasn't since opened another notice.
    if (container.read(expandedNoticeProvider) == id) {
      container.read(expandedNoticeProvider.notifier).collapse();
    }
    _show(
      messenger,
      'snack.markReadFailed'.tr(),
      action: 'actions.retry'.tr(),
      onAction: () => _openAndMarkRead(container, messenger, id),
    );
  }

  /// Swipe (bonus): flips read/unread and offers Undo.
  static Future<void> toggleReadBySwipe(
    BuildContext context,
    Notice notice,
  ) async {
    final container = ProviderScope.containerOf(context, listen: false);
    final messenger = ScaffoldMessenger.of(context);
    await _setRead(
      container,
      messenger,
      notice.id,
      read: !notice.isRead,
      offerUndo: true,
    );
  }

  static Future<void> _setRead(
    ProviderContainer container,
    ScaffoldMessengerState messenger,
    String id, {
    required bool read,
    required bool offerUndo,
  }) async {
    final controller = container.read(noticesControllerProvider.notifier);
    final pending = read ? controller.markRead(id) : controller.markUnread(id);

    // The change is already on screen (optimistic), so confirm right away.
    if (offerUndo) {
      _show(
        messenger,
        (read ? 'snack.markedRead' : 'snack.markedUnread').tr(),
        action: 'actions.undo'.tr(),
        onAction: () =>
            _setRead(container, messenger, id, read: !read, offerUndo: false),
      );
    }

    if (await pending == SaveResult.failed) {
      _show(
        messenger,
        (read ? 'snack.markReadFailed' : 'snack.markUnreadFailed').tr(),
        action: 'actions.retry'.tr(),
        onAction: () =>
            _setRead(container, messenger, id, read: read, offerUndo: false),
      );
    }
  }

  static Future<void> markAllRead(BuildContext context) async {
    final container = ProviderScope.containerOf(context, listen: false);
    final messenger = ScaffoldMessenger.of(context);
    await _markAll(container, messenger);
  }

  static Future<void> _markAll(
    ProviderContainer container,
    ScaffoldMessengerState messenger,
  ) async {
    final result = await container
        .read(noticesControllerProvider.notifier)
        .markAllRead();
    switch (result) {
      case SaveResult.saved:
        _show(messenger, 'snack.allMarkedRead'.tr());
      case SaveResult.failed:
        _show(
          messenger,
          'snack.markAllFailed'.tr(),
          action: 'actions.retry'.tr(),
          onAction: () => _markAll(container, messenger),
        );
      case SaveResult.ignored:
        break;
    }
  }

  /// Pull to refresh. A failed refresh keeps the current list on screen.
  static Future<void> refresh(BuildContext context) async {
    final container = ProviderScope.containerOf(context, listen: false);
    final messenger = ScaffoldMessenger.of(context);
    container.read(keptInUnreadViewProvider.notifier).clear();
    final ok = await container
        .read(noticesControllerProvider.notifier)
        .refresh();
    if (!ok) _show(messenger, 'snack.refreshFailed'.tr());
  }

  static Future<void> openLink(BuildContext context, Uri link) async {
    final messenger = ScaffoldMessenger.of(context);
    var opened = false;
    try {
      opened = await launchUrl(link, mode: LaunchMode.externalApplication);
    } catch (_) {
      opened = false;
    }
    if (!opened) _show(messenger, 'snack.linkFailed'.tr());
  }

  static void _show(
    ScaffoldMessengerState messenger,
    String message, {
    String? action,
    VoidCallback? onAction,
  }) {
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          duration: const Duration(seconds: 5),
          action: action == null || onAction == null
              ? null
              : SnackBarAction(
                  label: action.toUpperCase(),
                  onPressed: onAction,
                ),
        ),
      );
  }
}
