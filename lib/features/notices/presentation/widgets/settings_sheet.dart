import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/debug/debug_switches.dart';
import '../../../../core/l10n/app_locales.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/theme/theme_mode_controller.dart';
import '../controllers/notice_view_state.dart';
import '../controllers/notices_controller.dart';

/// Overflow button → bottom sheet with language, theme and the debug switches.
class SettingsButton extends StatelessWidget {
  const SettingsButton({super.key});

  @override
  Widget build(BuildContext context) => IconButton(
    tooltip: context.tr('actions.more'),
    icon: const Icon(Icons.tune_rounded),
    onPressed: () => showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (_) => const SettingsSheet(),
    ),
  );
}

class SettingsSheet extends ConsumerWidget {
  const SettingsSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final spacing = context.spacing;
    final textTheme = Theme.of(context).textTheme;
    final themeMode = ref.watch(themeModeControllerProvider);
    final debug = ref.watch(debugSwitchesControllerProvider);
    final debugCtrl = ref.read(debugSwitchesControllerProvider.notifier);

    Widget heading(String key) => Padding(
      padding: EdgeInsets.only(top: spacing.lg, bottom: spacing.sm),
      child: Text(
        context.tr(key),
        style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
      ),
    );

    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(spacing.xl, 0, spacing.xl, spacing.xl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            heading('menu.language'),
            SegmentedButton<Locale>(
              segments: [
                for (final locale in AppLocales.supported)
                  ButtonSegment(
                    value: locale,
                    label: Text(context.tr('language.${locale.languageCode}')),
                  ),
              ],
              selected: {context.locale},
              onSelectionChanged: (s) => context.setLocale(s.first),
            ),
            heading('menu.theme'),
            SegmentedButton<ThemeMode>(
              segments: [
                ButtonSegment(
                  value: ThemeMode.system,
                  label: Text(context.tr('menu.themeSystem')),
                ),
                ButtonSegment(
                  value: ThemeMode.light,
                  label: Text(context.tr('menu.themeLight')),
                ),
                ButtonSegment(
                  value: ThemeMode.dark,
                  label: Text(context.tr('menu.themeDark')),
                ),
              ],
              selected: {themeMode},
              onSelectionChanged: (s) =>
                  ref.read(themeModeControllerProvider.notifier).set(s.first),
            ),
            heading('menu.debug'),
            Text(context.tr('menu.debugHint'), style: textTheme.bodySmall),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(context.tr('menu.failNextLoad')),
              value: debug.failNextLoad,
              onChanged: debugCtrl.setFailNextLoad,
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(context.tr('menu.failNextSave')),
              value: debug.failNextSave,
              onChanged: debugCtrl.setFailNextSave,
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(context.tr('menu.emptyNextLoad')),
              value: debug.emptyNextLoad,
              onChanged: debugCtrl.setEmptyNextLoad,
            ),
            SizedBox(height: spacing.sm),
            OutlinedButton.icon(
              icon: const Icon(Icons.restart_alt_rounded),
              label: Text(context.tr('menu.reloadNow')),
              onPressed: () {
                Navigator.of(context).pop();
                ref.read(keptInUnreadViewProvider.notifier).clear();
                ref.read(expandedNoticeProvider.notifier).collapse();
                ref.read(noticesControllerProvider.notifier).reload();
              },
            ),
          ],
        ),
      ),
    );
  }
}
