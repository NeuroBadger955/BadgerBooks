import 'dart:io';
import 'package:badgerbooks/app/session.dart';
import 'package:badgerbooks/core/diagnostics.dart';
import 'package:badgerbooks/settings/domain/preferences.dart';
import 'package:badgerbooks/storage/preferences_database.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('defaults, update and reopen a real SQLite file', () async {
    final temp = await Directory.systemTemp.createTemp('badger_test_');
    addTearDown(() => temp.delete(recursive: true));
    final file = File('${temp.path}/prefs.db');
    final db = PreferencesDatabase(NativeDatabase(file));
    try {
      final initial = await db.load();
      expect(initial.language, Language.ru);
      expect(initial.appearance, Appearance.system);
      await db.save(initial.withLanguage(Language.en));
      await db.save((await db.load()).withAppearance(Appearance.dark));
    } finally {
      await db.close();
    }
    final reopened = PreferencesDatabase(NativeDatabase(file));
    addTearDown(reopened.close);
    final after = await reopened.load();
    expect(after.language, Language.en);
    expect(after.appearance, Appearance.dark);
  });

  test('unknown preference values fall back to defaults', () async {
    final db = PreferencesDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    await db.customStatement("INSERT INTO preferences VALUES (1, 'xx', 'missing')");
    expect((await db.load()).language, Language.ru);
    expect((await db.load()).appearance, Appearance.system);
  });

  test('opening errors never reach the export', () async {
    final log = Diagnostics();
    final session = await connect(() async => throw const FileSystemException(
      'Secret book title', '/private/user/secret.epub'), log);
    expect(session, isNull);
    expect(log.export(), '{"schema":1,"events":["storageOpenFailed"]}');
  });
}
