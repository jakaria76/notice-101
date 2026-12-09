import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/l10n/app_locales.dart';
import '../../../../core/theme/app_tokens.dart';
import '../controllers/notice_view_state.dart';

/// All / Unread (with live count badge) / Exams / Classes / General.
class FilterBar extends ConsumerWidget {
  const FilterBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(selectedFilterProvider);
    final unread = ref.watch(unreadCountProvider);
    final spacing = context.spacing;

    return Wrap(
      spacing: spacing.sm,
      runSpacing: spacing.sm,
      children: [
        for (final filter in NoticeFilter.values)
          _FilterChip(
            filter: filter,
            selected: filter == selected,
            count: filter == NoticeFilter.unread ? unread : null,
            onSelected: () =>
                ref.read(selectedFilterProvider.notifier).select(filter),
          ),
      ],
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.filter,
    required this.selected,
    required this.onSelected,
    this.count,
  });

  final NoticeFilter filter;
  final bool selected;
  final int? count;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final spacing = context.spacing;
    final textStyle = Theme.of(context).textTheme.labelLarge?.copyWith(
      color: selected ? scheme.onPrimary : scheme.onSurface,
      fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
    );
    final count = this.count;

    return Semantics(
      label: count == null || count == 0
          ? null
          : context.tr(
              'filters.unreadCount',
              args: [localizeDigits('$count', context.locale)],
            ),
      child: ChoiceChip(
        // Small like the wireframe; the default padded tap target keeps it
        // 48 dp tall for touch.
        visualDensity: const VisualDensity(horizontal: -2, vertical: -4),
        labelPadding: EdgeInsets.symmetric(horizontal: spacing.xs),
        selected: selected,
        onSelected: (_) => onSelected(),
        label: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(context.tr(filter.labelKey), style: textStyle),
            if (count != null && count > 0) ...[
              SizedBox(width: spacing.xs + 2),
              ExcludeSemantics(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 180),
                  transitionBuilder: (child, animation) =>
                      ScaleTransition(scale: animation, child: child),
                  child: Container(
                    key: ValueKey(count),
                    constraints: const BoxConstraints(minWidth: 20),
                    padding: EdgeInsets.symmetric(
                      horizontal: spacing.xs + 2,
                      vertical: 1,
                    ),
                    decoration: BoxDecoration(
                      color: selected ? scheme.onPrimary : scheme.primary,
                      borderRadius: BorderRadius.circular(spacing.radius),
                    ),
                    child: Text(
                      localizeDigits('$count', context.locale),
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: selected ? scheme.primary : scheme.onPrimary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
