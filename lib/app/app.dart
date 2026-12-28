import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import '../core/diagnostics.dart';
import '../core/strings.dart';
import '../library/library_page.dart';
import '../settings/domain/preferences.dart';
import '../settings/settings_page.dart';
import 'diagnostics_page.dart';
import 'session.dart';

const locales = [Locale('ru'), Locale('en')];

class Startup extends StatefulWidget {
  const Startup({required this.open, required this.log, super.key});
  final OpenStore open;
  final Diagnostics log;
  @override
  State<Startup> createState() => _StartupState();
}

class _StartupState extends State<Startup> {
  Session? _session;
  bool _busy = true;
  @override
  void initState() {
    super.initState();
    unawaited(_open());
  }

  Future<void> _open() async {
    final session = await connect(widget.open, widget.log);
    if (!mounted) {
      await session?.store.close();
      return;
    }
    setState(() {
      _session = session;
      _busy = false;
    });
  }

  @override
  void dispose() {
    unawaited(_session?.store.close());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final session = _session;
    if (session != null) {
      return ProviderScope(
        overrides: [sessionProvider.overrideWithValue(session)],
        child: const BadgerBooks(),
      );
    }
    const strings = Strings(false);
    return MaterialApp(
      title: 'BadgerBooks',
      debugShowCheckedModeBanner: false,
      locale: locales.first,
      supportedLocales: locales,
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      home: Scaffold(body: SafeArea(child: Center(child: Padding(
        padding: const EdgeInsets.all(24),
        child: _busy ? const CircularProgressIndicator() : Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(strings.storageFailed, textAlign: TextAlign.center),
            const SizedBox(height: 16),
            FilledButton(onPressed: () {
              setState(() => _busy = true);
              unawaited(_open());
            }, child: Text(strings.retry)),
          ],
        ),
      )))),
    );
  }
}

GoRouter buildRouter({String initial = '/'}) => GoRouter(
  initialLocation: initial,
  routes: [
    GoRoute(path: '/', builder: (_, _) => const LibraryPage(), routes: [
      GoRoute(path: 'settings', builder: (_, _) => const SettingsPage(), routes: [
        GoRoute(path: 'diagnostics', builder: (_, _) => const DiagnosticsPage()),
      ]),
    ]),
  ],
  errorBuilder: (context, _) {
    final s = Strings.of(context);
    return Scaffold(body: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
      Text(s.missing),
      FilledButton(onPressed: () => context.go('/'), child: Text(s.back)),
    ])));
  },
);

final routerProvider = Provider<GoRouter>((ref) {
  final router = buildRouter();
  ref.onDispose(router.dispose);
  return router;
});

class BadgerBooks extends ConsumerWidget {
  const BadgerBooks({super.key});

  ThemeData _theme(Brightness brightness) {
    final colors = ColorScheme.fromSeed(
      seedColor: const Color(0xff98421c),
      brightness: brightness,
      surface: brightness == Brightness.light ? const Color(0xfffaf7f0) : const Color(0xff1d1916),
    );
    return ThemeData(colorScheme: colors, scaffoldBackgroundColor: colors.surface);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prefs = ref.watch(preferencesProvider);
    return MaterialApp.router(
      title: 'BadgerBooks',
      debugShowCheckedModeBanner: false,
      routerConfig: ref.watch(routerProvider),
      locale: Locale(prefs.language.name),
      supportedLocales: locales,
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      theme: _theme(Brightness.light),
      darkTheme: _theme(Brightness.dark),
      themeMode: switch (prefs.appearance) {
        Appearance.system => ThemeMode.system,
        Appearance.dark => ThemeMode.dark,
        Appearance.light => ThemeMode.light,
      },
    );
  }
}
