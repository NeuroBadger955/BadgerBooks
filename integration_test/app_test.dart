import 'package:badgerbooks/app/app.dart';
import 'package:badgerbooks/core/diagnostics.dart';
import 'package:badgerbooks/storage/preferences_database.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('native application support, SQLite and navigation', (tester) async {
    final log = Diagnostics();
    await tester.pumpWidget(Startup(open: openPreferences, log: log));
    final action = find.byKey(const Key('settings'));
    for (var i = 0; i < 100 && action.evaluate().isEmpty; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(action, findsOneWidget);
    expect(log.export(), contains('ready'));
    await tester.tap(action);
    await tester.pumpAndSettle();
    expect(find.text('English'), findsOneWidget);
    expect(find.text('Русский'), findsOneWidget);
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(action, findsOneWidget);
  });
}
