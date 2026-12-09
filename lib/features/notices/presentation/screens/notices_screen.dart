import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../domain/notice.dart';
import '../controllers/notice_view_state.dart';
import '../controllers/notices_controller.dart';
import '../notice_actions.dart';
import '../widgets/filter_bar.dart';
import '../widgets/notice_card.dart';
import '../widgets/notice_skeleton.dart';
import '../widgets/settings_sheet.dart';
import '../widgets/status_view.dart';

/// The whole app: one screen with loading, error, empty and list states.
class NoticesScreen extends ConsumerWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notices = ref.watch(noticesControllerProvider);

    // Order matters. Riverpod 3 keeps the previous list inside loading and
    // error states, so check those first. Pull-to-refresh never enters a
    // loading state (see NoticesController.refresh), so it keeps the list.
    final Widget body;
    final bool hasList;
    if (notices.isLoading) {
      hasList = false;
      body = const NoticeSkeletonList();
    } else if (notices.hasError) {
      hasList = false;
      body = _ErrorState(
        onRetry: ref.read(noticesControllerProvider.notifier).reload,
      );
    } else {
      hasList = notices.value?.isNotEmpty ?? false;
      body = hasList ? const _NoticeList() : const _EmptyState();
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('app.title')),
        actions: [
          if (hasList) const _MarkAllReadButton(),
          const SettingsButton(),
        ],
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        child: body,
      ),
    );
  }
}

class _MarkAllReadButton extends ConsumerWidget {
  const _MarkAllReadButton();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final unread = ref.watch(unreadCountProvider);
    return TextButton(
      onPressed: unread == 0 ? null : () => NoticeActions.markAllRead(context),
      child: Text(context.tr('actions.markAllRead')),
    );
  }
}

class _NoticeList extends ConsumerWidget {
  const _NoticeList();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final spacing = context.spacing;
    final visible = ref.watch(visibleNoticesProvider);
    final filter = ref.watch(selectedFilterProvider);
    final expandedId = ref.watch(expandedNoticeProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(
            spacing.lg,
            spacing.xs,
            spacing.lg,
            spacing.sm,
          ),
          child: const FilterBar(),
        ),
        Expanded(
          child: RefreshIndicator(
            onRefresh: () => NoticeActions.refresh(context),
            child: visible.isEmpty
                ? _FilteredEmptyState(filter: filter)
                : ListView.separated(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: EdgeInsets.fromLTRB(
                      spacing.lg,
                      spacing.sm,
                      spacing.lg,
                      spacing.xxl,
                    ),
                    itemCount: visible.length,
                    separatorBuilder: (_, _) => SizedBox(height: spacing.md),
                    itemBuilder: (context, i) {
                      final notice = visible[i];
                      return _SwipeToToggle(
                        key: ValueKey(notice.id),
                        notice: notice,
                        child: NoticeCard(
                          notice: notice,
                          expanded: notice.id == expandedId,
                          onTap: () =>
                              NoticeActions.toggleOpen(context, notice),
                          onOpenLink: (link) =>
                              NoticeActions.openLink(context, link),
                        ),
                      );
                    },
                  ),
          ),
        ),
      ],
    );
  }
}

/// Bonus: swipe either way to flip read/unread. The card never actually
/// leaves; `confirmDismiss` returns false and the state change does the rest.
class _SwipeToToggle extends StatelessWidget {
  const _SwipeToToggle({super.key, required this.notice, required this.child});

  final Notice notice;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final spacing = context.spacing;
    final label = context.tr(
      notice.isRead ? 'swipe.markUnread' : 'swipe.markRead',
    );
    final icon = notice.isRead
        ? Icons.mark_email_unread_outlined
        : Icons.drafts_outlined;

    Widget background(AlignmentGeometry alignment) => Container(
      alignment: alignment,
      padding: EdgeInsets.symmetric(horizontal: spacing.xl),
      decoration: BoxDecoration(
        color: scheme.primaryContainer,
        borderRadius: BorderRadius.circular(spacing.radius),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: scheme.onPrimaryContainer),
          SizedBox(width: spacing.sm),
          Text(
            label,
            style: TextStyle(
              color: scheme.onPrimaryContainer,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );

    return Semantics(
      customSemanticsActions: {
        CustomSemanticsAction(label: label): () =>
            NoticeActions.toggleReadBySwipe(context, notice),
      },
      child: Dismissible(
        key: ValueKey('swipe-${notice.id}'),
        background: background(AlignmentDirectional.centerStart),
        secondaryBackground: background(AlignmentDirectional.centerEnd),
        confirmDismiss: (_) async {
          // Fire and forget: the change is optimistic, so the card updates
          // at once and the snackbar reports the outcome.
          unawaited(NoticeActions.toggleReadBySwipe(context, notice));
          return false;
        },
        child: child,
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) => RefreshIndicator(
    onRefresh: () => NoticeActions.refresh(context),
    child: StatusView(
      icon: Icons.campaign_outlined,
      iconColor: Theme.of(context).colorScheme.primary,
      wellColor: context.noticeColors.iconWell,
      title: context.tr('states.emptyTitle'),
      message: context.tr('states.emptyBody'),
    ),
  );
}

class _FilteredEmptyState extends StatelessWidget {
  const _FilteredEmptyState({required this.filter});

  final NoticeFilter filter;

  @override
  Widget build(BuildContext context) {
    final caughtUp = filter == NoticeFilter.unread;
    return StatusView(
      icon: caughtUp ? Icons.task_alt_rounded : Icons.inbox_outlined,
      iconColor: Theme.of(context).colorScheme.primary,
      wellColor: context.noticeColors.iconWell,
      title: context.tr(
        caughtUp ? 'states.caughtUpTitle' : 'states.categoryEmptyTitle',
      ),
      message: context.tr(
        caughtUp ? 'states.caughtUpBody' : 'states.categoryEmptyBody',
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  const _ErrorState({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => StatusView(
    icon: Icons.warning_amber_rounded,
    iconColor: Theme.of(context).colorScheme.error,
    wellColor: context.noticeColors.dangerWell,
    title: context.tr('states.errorTitle'),
    message: context.tr('states.errorBody'),
    action: FilledButton(
      onPressed: onRetry,
      child: Text(context.tr('actions.retry')),
    ),
  );
}
