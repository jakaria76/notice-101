import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/l10n/relative_time.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../domain/notice.dart';

/// One notice. Collapsed it shows title + meta; tapped, it grows in place to
/// show the full text (no detail screen).
///
/// Unread is signalled four ways so colour is never the only cue:
/// a "New" label, bold title, full opacity, and a screen-reader status.
class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.expanded,
    required this.onTap,
    required this.onOpenLink,
  });

  final Notice notice;
  final bool expanded;
  final VoidCallback onTap;
  final ValueChanged<Uri> onOpenLink;

  static const _motion = Duration(milliseconds: 220);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final spacing = context.spacing;
    final colors = context.noticeColors;
    final language = context.locale.languageCode;
    final unread = !notice.isRead;
    // Read items fade back, but an opened card is always fully legible.
    final faded = !unread && !expanded;
    // An open card is being read right now, so it looks fully 'on' (white,
    // bold, coloured icon) even though it is already marked read.
    final active = unread || expanded;

    final meta =
        '${formatRelativeTime(context, notice.publishedAt)} · ${context.tr('category.${notice.category.name}')}';

    return Semantics(
      button: true,
      expanded: expanded,
      label: context.tr(unread ? 'notice.unread' : 'notice.read'),
      hint: context.tr(expanded ? 'notice.tapToClose' : 'notice.tapToOpen'),
      child: AnimatedOpacity(
        duration: _motion,
        opacity: faded ? colors.readOpacity : 1,
        child: Material(
          color: active ? colors.unreadCard : colors.readCard,
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(spacing.radius),
            side: BorderSide(
              color: active ? colors.unreadBorder : colors.readBorder,
            ),
          ),
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: EdgeInsets.all(spacing.md),
              child: AnimatedSize(
                duration: _motion,
                curve: Curves.easeOutCubic,
                alignment: Alignment.topCenter,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        _CategoryIcon(
                          category: notice.category,
                          active: active,
                        ),
                        SizedBox(width: spacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                notice.title(language),
                                maxLines: expanded ? null : 2,
                                overflow: expanded
                                    ? null
                                    : TextOverflow.ellipsis,
                                style: theme.textTheme.titleSmall?.copyWith(
                                  fontWeight: active
                                      ? FontWeight.w700
                                      : FontWeight.w500,
                                ),
                              ),
                              SizedBox(height: spacing.xxs),
                              Text(
                                meta,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: colors.muted,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (unread) ...[
                          SizedBox(width: spacing.sm),
                          const _NewLabel(),
                        ],
                      ],
                    ),
                    if (expanded) ...[
                      SizedBox(height: spacing.md),
                      // Full width under the header, like the wireframe.
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: spacing.xxs),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              notice.body(language),
                              style: theme.textTheme.bodyMedium?.copyWith(
                                height: 1.45,
                              ),
                            ),
                            if (notice.link case final link?) ...[
                              SizedBox(height: spacing.md),
                              ActionChip(
                                avatar: Icon(
                                  Icons.attach_file_rounded,
                                  size: 18,
                                  color: theme.colorScheme.primary,
                                ),
                                label: Text(
                                  '${context.tr('notice.attachment')} · ${link.host}',
                                ),
                                onPressed: () => onOpenLink(link),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CategoryIcon extends StatelessWidget {
  const _CategoryIcon({required this.category, required this.active});

  final NoticeCategory category;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final colors = context.noticeColors;
    return Container(
      width: spacing.iconWell,
      height: spacing.iconWell,
      decoration: BoxDecoration(
        color: active ? colors.iconWell : colors.iconWellRead,
        borderRadius: BorderRadius.circular(spacing.radius - 4),
      ),
      child: Icon(
        switch (category) {
          // Same metaphors as the wireframe.
          NoticeCategory.exams => Icons.campaign_outlined,
          NoticeCategory.classes => Icons.videocam_outlined,
          NoticeCategory.general => Icons.description_outlined,
        },
        size: 22,
        color: active ? Theme.of(context).colorScheme.primary : colors.muted,
      ),
    );
  }
}

class _NewLabel extends StatelessWidget {
  const _NewLabel();

  @override
  Widget build(BuildContext context) {
    // Plain bold word, as in the wireframe. A word (not just a dot or a
    // colour) keeps "unread" readable for colour-blind users.
    return ExcludeSemantics(
      // The card's semantics already say "Unread".
      child: Text(
        context.tr('notice.new'),
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
          color: context.noticeColors.newBadgeForeground,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
