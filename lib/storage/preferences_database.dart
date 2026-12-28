import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import '../settings/domain/preferences.dart';

Future<PreferenceStore> openPreferences() async {
  final dir = await getApplicationSupportDirectory();
  await dir.create(recursive: true);
  final file = File(p.join(dir.path, 'preferences.sqlite'));
  return PreferencesDatabase(NativeDatabase.createInBackground(file));
}

/// Only one row in stage 01. Manual SQL via Drift, no generated tables.
/// Schema changes must supply explicit migrations.
final class PreferencesDatabase extends GeneratedDatabase implements PreferenceStore {
  PreferencesDatabase(super.executor);

  @override
  int get schemaVersion => 1;

  @override
  Iterable<TableInfo<Table, dynamic>> get allTables => const [];

  @override
  Iterable<DatabaseSchemaEntity> get allSchemaEntities => const [];

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (_) => customStatement(
      'CREATE TABLE preferences (slot INTEGER PRIMARY KEY CHECK (slot = 1), '
      'language TEXT NOT NULL, appearance TEXT NOT NULL)'),
  );

  @override
  Future<Preferences> load() async {
    final row = await customSelect(
      'SELECT language, appearance FROM preferences WHERE slot = 1',
    ).getSingleOrNull();
    if (row == null) return const Preferences();
    return Preferences(
      language: Language.values.asNameMap()[row.read<String>('language')] ?? Language.ru,
      appearance: Appearance.values.asNameMap()[row.read<String>('appearance')] ?? Appearance.system,
    );
  }

  @override
  Future<void> save(Preferences preferences) => customStatement(
    'INSERT OR REPLACE INTO preferences (slot, language, appearance) VALUES (1, ?, ?)',
    [preferences.language.name, preferences.appearance.name],
  );
}
