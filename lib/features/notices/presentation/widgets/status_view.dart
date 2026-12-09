import 'package:flutter/material.dart';

import '../../../../core/theme/app_tokens.dart';

/// Centered icon + title + message (+ optional action). Used for the empty,
/// "all caught up" and error states. Always scrollable so pull-to-refresh
/// still works when there is nothing to list.
class StatusView extends StatelessWidget {
  const StatusView({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.wellColor,
    required this.title,
    required this.message,
    this.action,
  });

  final IconData icon;
  final Color iconColor;
  final Color wellColor;
  final String title;
  final String message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final spacing = context.spacing;

    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: Center(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: spacing.xxl,
                vertical: spacing.xl,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ExcludeSemantics(
                    child: Container(
                      width: 88,
                      height: 88,
                      decoration: BoxDecoration(
                        color: wellColor,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(icon, size: 40, color: iconColor),
                    ),
                  ),
                  SizedBox(height: spacing.lg),
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: spacing.xs),
                  Text(
                    message,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: context.noticeColors.muted,
                    ),
                  ),
                  if (action case final action?) ...[
                    SizedBox(height: spacing.lg),
                    action,
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
