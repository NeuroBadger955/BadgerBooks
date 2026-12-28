import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import '../core/strings.dart';

class LibraryPage extends StatelessWidget {
  const LibraryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final s = Strings.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    void settings() => context.go('/settings');
    return Scaffold(
      appBar: AppBar(
        title: const Text('BadgerBooks', style: TextStyle(fontWeight: FontWeight.w700)),
        actions: [IconButton(
          key: const Key('settings'), tooltip: s.settings,
          onPressed: settings, icon: const Icon(Icons.settings_outlined),
        ), const SizedBox(width: 8)],
      ),
      body: SafeArea(child: Center(child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 960),
        child: ListView(padding: const EdgeInsets.fromLTRB(24, 28, 24, 40), children: [
          Text(s.library, style: theme.textTheme.headlineLarge?.copyWith(fontWeight: FontWeight.w600)),
          const SizedBox(height: 24),
          DecoratedBox(
            decoration: BoxDecoration(
              color: colors.surfaceContainer,
              borderRadius: BorderRadius.circular(26),
              border: Border.all(color: colors.outlineVariant),
            ),
            child: Padding(padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 44),
              child: Column(children: [
                ExcludeSemantics(child: Row(mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.end, children: [
                    for (final (h, color) in const [
                      (59.0, 0xffc46032), (74.0, 0xff744732),
                      (65.0, 0xffd69a45), (54.0, 0xff6d8070),
                    ])
                      Container(width: 19, height: h,
                        margin: const EdgeInsets.symmetric(horizontal: 2),
                        alignment: Alignment.bottomCenter,
                        padding: const EdgeInsets.only(bottom: 9),
                        decoration: BoxDecoration(color: Color(color), borderRadius: BorderRadius.circular(4)),
                        child: const SizedBox(width: 13, height: 2, child: ColoredBox(color: Color(0x99ffffff)))),
                  ])),
                const SizedBox(height: 24),
                Text(s.empty, textAlign: TextAlign.center, style: theme.textTheme.headlineSmall),
                const SizedBox(height: 12),
                ConstrainedBox(constraints: const BoxConstraints(maxWidth: 420),
                  child: Text(s.stage, textAlign: TextAlign.center,
                    style: theme.textTheme.bodyLarge?.copyWith(color: colors.onSurfaceVariant))),
                const SizedBox(height: 24),
                FilledButton(onPressed: settings, child: Text(s.style, textAlign: TextAlign.center)),
              ]),
            ),
          ),
          const SizedBox(height: 18),
          Row(children: [
            Icon(Icons.offline_bolt_outlined, size: 18, color: colors.primary),
            const SizedBox(width: 8),
            Expanded(child: Text(s.offline, style: theme.textTheme.bodyMedium)),
          ]),
        ]),
      ))),
    );
  }
}
