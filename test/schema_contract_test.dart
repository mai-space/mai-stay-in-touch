import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mai_stay_in_touch/data/app_database.dart';

/// Hält das aktuelle Schema fest. Ändert es sich, schlägt der Test fehl,
/// bis Migration, Migrationstest und Fixture angepasst sind (siehe
/// CLAUDE.md): `UPDATE_SCHEMA=1 flutter test test/schema_contract_test.dart`
const _fixture = 'test/schema/current.sql';

Future<String> currentSchema() async {
  final db = AppDatabase(NativeDatabase.memory());
  final rows = await db
      .customSelect(
        'SELECT sql FROM sqlite_master WHERE sql IS NOT NULL ORDER BY type DESC, name',
      )
      .get();
  await db.close();
  return [
    '-- schemaVersion ${db.schemaVersion}',
    for (final r in rows) '${r.read<String>('sql').trim()};',
  ].join('\n---\n');
}

void main() {
  test('schema fixture matches the app schema', () async {
    final schema = await currentSchema();
    if (Platform.environment['UPDATE_SCHEMA'] == '1') {
      File(_fixture)
        ..parent.createSync(recursive: true)
        ..writeAsStringSync('$schema\n');
    }
    expect(File(_fixture).readAsStringSync().trim(), schema.trim());
  });

  test('v1-Schema (ältestes veröffentlichtes) öffnet und behält Daten', () async {
    // Vorlage für künftige Migrationstests: echtes v1-Schema mit Bestandsdaten.
    final db = AppDatabase(NativeDatabase.memory(setup: (raw) {
      final sql = File('test/migrations/v1.sql').readAsStringSync();
      for (final statement in sql.split('---')) {
        final body = statement
            .split('\n')
            .where((l) => !l.startsWith('--'))
            .join('\n')
            .trim();
        if (body.isNotEmpty) raw.execute(body);
      }
      raw.execute(
        'INSERT INTO people (id, name, whatsapp, importance, archived, '
        'created_at, updated_at) '
        "VALUES ('p1', 'Alex Beispiel', 1, 3, 0, 0, 0)",
      );
      raw.execute('PRAGMA user_version = 1');
    }));
    addTearDown(db.close);
    final people = await db.select(db.people).get();
    expect(people.single.name, 'Alex Beispiel');
  });

  test('Migration v1 → v2: Bestand gehört dem ersten Profil', () async {
    final db = AppDatabase(NativeDatabase.memory(setup: (raw) {
      final sql = File('test/migrations/v1.sql').readAsStringSync();
      for (final statement in sql.split('---')) {
        final body = statement
            .split('\n')
            .where((l) => !l.startsWith('--'))
            .join('\n')
            .trim();
        if (body.isNotEmpty) raw.execute(body);
      }
      raw.execute(
        'INSERT INTO people (id, name, phone, whatsapp, importance, archived, '
        'created_at, updated_at) '
        "VALUES ('p1', 'Alex Beispiel', '0171 1111111', 1, 3, 0, 0, 0)",
      );
      raw.execute(
        'INSERT INTO contact_events (id, person_id, kind, at) '
        "VALUES ('e1', 'p1', 0, 1760000000)",
      );
      raw.execute(
        'INSERT INTO daily_suggestions (id, day, person_id, status, created_at) '
        "VALUES ('s1', '2026-10-12', 'p1', 1, 1760000000)",
      );
      raw.execute('PRAGMA user_version = 1');
    }));
    addTearDown(db.close);
    final profile = (await db.select(db.profiles).get()).single;
    final person = (await db.select(db.people).get()).single;
    expect(person.profileId, profile.id);
    expect(person.phone, '0171 1111111');
    expect(person.familyContactId, isNull);
    final suggestion = (await db.select(db.dailySuggestions).get()).single;
    expect(suggestion.profileId, profile.id);
    final event = (await db.select(db.contactEvents).get()).single;
    expect(event.deleted, isFalse);
    expect(await db.select(db.hubAccounts).get(), isEmpty);
  });
}
