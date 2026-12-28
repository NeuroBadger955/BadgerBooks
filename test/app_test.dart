import 'package:badgerbooks/app/app.dart';
import 'package:badgerbooks/core/diagnostics.dart';
import 'package:badgerbooks/settings/domain/preferences.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class MemoryStore implements PreferenceStore {
  Preferences current = const Preferences();
  bool fail = false;
  @override
  Future<Preferences> load() async => current;
  @override
  Future<void> save(Preferences preferences) async {
    if (fail) throw StateError('private/book.epub');
    current = preferences;
  }
  @override
  Future<void> close() async {}
}

void main() {
  testWidgets('unknown routes offer a way home and do not echo the path', (tester) async {
    final router = buildRouter(initial: '/secret-book-title');
    addTearDown(router.dispose);
    await tester.pumpWidget(MaterialApp.router(
      routerConfig: router, locale: locales.first, supportedLocales: locales,
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
    ));
    await tester.pumpAndSettle();
    expect(find.text('Раздел не найден'), findsOneWidget);
    expect(find.textContaining('secret-book-title'), findsNothing);
    await tester.tap(find.text('Вернуться в библиотеку'));
    await tester.pumpAndSettle();
    expect(find.text('Библиотека'), findsOneWidget);
  });

  testWidgets('phone navigation preserves route and language', (tester) async {
    tester.view.physicalSize = const Size(360, 760);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final store = MemoryStore();
    await tester.pumpWidget(Startup(open: () async => store, log: Diagnostics()));
    await tester.pumpAndSettle();
    expect(find.text('Библиотека'), findsOneWidget);
    for (final id in ['settings', 'en', 'dark', 'diagnostics']) {
      final item = find.byKey(Key(id));
      await tester.ensureVisible(item);
      await tester.tap(item);
      await tester.pumpAndSettle();
    }
    expect(find.text('Diagnostics'), findsOneWidget);
    expect(store.current.language, Language.en);
    expect(store.current.appearance, Appearance.dark);
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.text('Settings'), findsOneWidget);
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.text('Library'), findsOneWidget);
  });

  testWidgets('startup retry, failed save keeps the old language and hides paths', (tester) async {
    var attempts = 0;
    final store = MemoryStore()..fail = true;
    final log = Diagnostics();
    await tester.pumpWidget(Startup(log: log, open: () async {
      if (++attempts == 1) throw StateError('private');
      return store;
    }));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Повторить'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('settings')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();
    expect(find.text('Не удалось сохранить настройку'), findsOneWidget);
    expect(find.text('Настройки'), findsOneWidget);
    expect(log.export(), isNot(contains('private')));
    expect(log.export(), contains('storageWriteFailed'));
  });
}
