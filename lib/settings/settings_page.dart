import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import '../app/session.dart';
import '../core/strings.dart';
import 'domain/preferences.dart';

class SettingsPage extends ConsumerStatefulWidget {
  const SettingsPage({super.key});
  @override
  ConsumerState<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends ConsumerState<SettingsPage> {
  bool _busy = false;
  Future<void> _select(Preferences prefs) async {
    if (_busy) return;
    setState(() => _busy = true);
    final ok = await ref.read(preferencesProvider.notifier).updatePreferences(prefs);
    if (!mounted) return;
    setState(() => _busy = false);
    if (!ok) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(Strings.of(context).saveFailed)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final prefs = ref.watch(preferencesProvider);
    final s = Strings.of(context);
    final heading = Theme.of(context).textTheme.titleMedium;
    return Scaffold(
      appBar: AppBar(title: Text(s.settings)),
      body: SafeArea(child: Center(child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        child: ListView(padding: const EdgeInsets.all(24), children: [
          Text(s.language, style: heading),
          const SizedBox(height: 8),
          Wrap(spacing: 10, runSpacing: 4, children: [
            for (final lang in Language.values)
              ChoiceChip(key: ValueKey(lang.name), label: Text(lang == Language.ru ? 'Русский' : 'English'),
                selected: prefs.language == lang,
                onSelected: _busy ? null : (selected) { if (selected) _select(prefs.withLanguage(lang)); }),
          ]),
          const SizedBox(height: 24),
          Text(s.appearance, style: heading),
          const SizedBox(height: 8),
          Wrap(spacing: 10, runSpacing: 4, children: [
            for (final mode in Appearance.values)
              ChoiceChip(key: ValueKey(mode.name), label: Text(s.mode(mode)),
                selected: prefs.appearance == mode,
                onSelected: _busy ? null : (selected) { if (selected) _select(prefs.withAppearance(mode)); }),
          ]),
          const SizedBox(height: 24),
          Text(s.device),
          const Divider(height: 40),
          ListTile(
            key: const Key('diagnostics'), title: Text(s.diagnostics),
            leading: const Icon(Icons.monitor_heart_outlined), trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go('/settings/diagnostics'),
          ),
          ListTile(
            title: Text(s.licenses), leading: const Icon(Icons.description_outlined),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => showLicensePage(context: context, applicationName: 'BadgerBooks',
              applicationVersion: '0.1.0'),
          ),
        ]),
      ))),
    );
  }
}
