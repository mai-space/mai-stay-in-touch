import 'dart:async';

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../sync/clock.dart';
import '../app_database.dart';
import '../settings.dart';

const _uuid = Uuid();

/// Arten von Profilen (Protokoll § 9).
abstract final class ProfileKind {
  static const adult = 'adult';
  static const child = 'child';
  static const pet = 'pet';
  static const all = [adult, child];
}

/// Nutzerprofile: wer die App gerade nutzt („Für wen?“). Kontakte, Verlauf
/// und Tagesvorschläge gehören immer einem Profil. Ohne Familienserver rein
/// lokal; mit Server geteilt im gemeinsamen `hub`-Bereich.
class ProfileRepository {
  ProfileRepository(this.db);

  final AppDatabase db;

  Settings get _settings => Settings(db);

  /// Farben für neue Profile (der Reihe nach).
  static const palette = [
    '#2E7D6B',
    '#B5562B',
    '#3D5A98',
    '#8A4F9E',
    '#A07A1F',
    '#2F7FA3',
  ];

  SimpleSelectStatement<$ProfilesTable, Profile> _alive() =>
      db.select(db.profiles)
        ..where((t) => t.deleted.equals(false))
        ..orderBy([
          (t) => OrderingTerm(expression: t.createdAt),
          (t) => OrderingTerm(expression: t.id),
        ]);

  Future<List<Profile>> all() => _alive().get();

  Stream<List<Profile>> watchAll() => _alive().watch();

  Future<Profile?> byId(String id) =>
      (db.select(db.profiles)..where((t) => t.id.equals(id))).getSingleOrNull();

  /// Stellt sicher, dass es mindestens ein Profil gibt, und liefert das
  /// aktive (gespeichert, sonst das erste).
  Future<String> activeId() async {
    final stored = await _settings.get(SettingKeys.activeProfile);
    final list = await all();
    if (stored != null && list.any((p) => p.id == stored)) return stored;
    final self = await _settings.get(SettingKeys.selfProfile);
    if (self != null && list.any((p) => p.id == self)) return self;
    if (list.isNotEmpty) return list.first.id;
    return _createSelf();
  }

  Future<Profile> active() async => (await byId(await activeId()))!;

  /// Aktives Profil, bei jedem Wechsel neu.
  Stream<String> watchActiveId() => db
      .tableUpdates(TableUpdateQuery.onAllTables([db.localSettings, db.profiles]))
      .map((_) => null)
      .transform(_startWith(null))
      .asyncMap((_) => activeId())
      .distinct();

  Future<void> setActive(String id) => _settings.set(SettingKeys.activeProfile, id);

  /// Eigenes Profil dieser Installation (mit Server: `user_id` des Kontos).
  Future<String> selfId() async {
    final stored = await _settings.get(SettingKeys.selfProfile);
    final row = stored == null ? null : await byId(stored);
    if (row != null && !row.deleted) return stored!;
    final first = (await all()).firstOrNull;
    final id = first?.id ?? await _createSelf();
    await _settings.set(SettingKeys.selfProfile, id);
    return id;
  }

  Future<String> _createSelf() async {
    final id = _uuid.v4();
    await db.into(db.profiles).insert(
      ProfilesCompanion.insert(
        id: id,
        name: '',
        color: Value(palette.first),
        createdAt: DateTime.now(),
        hubHlc: Value(stamp(db)),
      ),
    );
    await _settings.set(SettingKeys.selfProfile, id);
    return id;
  }

  Future<String> add({
    required String name,
    String kind = ProfileKind.adult,
    String? color,
  }) async {
    final id = _uuid.v4();
    final count = (await all()).length;
    await db.into(db.profiles).insert(
      ProfilesCompanion.insert(
        id: id,
        name: name.trim(),
        kind: Value(kind),
        color: Value(color ?? palette[count % palette.length]),
        createdAt: DateTime.now(),
        hubHlc: Value(stamp(db)),
      ),
    );
    return id;
  }

  Future<void> update(
    String id, {
    Value<String> name = const Value.absent(),
    Value<String> short = const Value.absent(),
    Value<String> color = const Value.absent(),
    Value<String> kind = const Value.absent(),
    Value<String?> userId = const Value.absent(),
  }) => (db.update(db.profiles)..where((t) => t.id.equals(id))).write(
    ProfilesCompanion(
      name: name.present ? Value(name.value.trim()) : name,
      short: short,
      color: color,
      kind: kind,
      userId: userId,
      hubHlc: Value(stamp(db)),
      hubNode: const Value(''),
    ),
  );

  /// Entfernt ein Profil (Grabstein). Das letzte und das eigene Profil
  /// bleiben; Kontakte des Profils werden archiviert.
  Future<bool> remove(String id) async {
    final list = await all();
    if (list.length <= 1 || id == await selfId()) return false;
    await db.transaction(() async {
      await (db.update(db.profiles)..where((t) => t.id.equals(id))).write(
        ProfilesCompanion(
          deleted: const Value(true),
          hubHlc: Value(stamp(db)),
          hubNode: const Value(''),
        ),
      );
      await (db.update(db.people)..where((t) => t.profileId.equals(id))).write(
        PeopleCompanion(
          archived: const Value(true),
          updatedAt: Value(DateTime.now()),
          hubHlc: Value(stamp(db)),
          hubNode: const Value(''),
        ),
      );
    });
    if (await _settings.get(SettingKeys.activeProfile) == id) {
      await setActive(await selfId());
    }
    return true;
  }

  /// Schreibt alle Verweise von Profil [from] auf [to] um (zwei Profile
  /// desselben Kontos nach dem ersten Verbinden, CLIENT-GUIDE § 4).
  Future<void> mergeInto(String from, String to) => db.transaction(() async {
    for (final sql in [
      'UPDATE people SET profile_id = ?2, hub_hlc = ?3, hub_node = \'\' WHERE profile_id = ?1',
      'UPDATE daily_suggestions SET profile_id = ?2, hub_hlc = ?3, hub_node = \'\' WHERE profile_id = ?1',
      'UPDATE family_events SET profile_id = ?2, hub_hlc = ?3, hub_node = \'\' WHERE profile_id = ?1',
      'UPDATE family_contacts SET shared_by = ?2, hub_hlc = ?3, hub_node = \'\' WHERE shared_by = ?1',
    ]) {
      await db.customUpdate(
        sql,
        variables: [Variable(from), Variable(to), Variable(stamp(db))],
        updates: {db.people, db.dailySuggestions, db.familyEvents, db.familyContacts},
      );
    }
    await (db.update(db.profiles)..where((t) => t.id.equals(from))).write(
      ProfilesCompanion(
        deleted: const Value(true),
        hubHlc: Value(stamp(db)),
        hubNode: const Value(''),
      ),
    );
    for (final key in [SettingKeys.activeProfile, SettingKeys.selfProfile]) {
      if (await _settings.get(key) == from) await _settings.set(key, to);
    }
  });
}

StreamTransformer<T, T> _startWith<T>(T value) =>
    StreamTransformer.fromBind((s) async* {
      yield value;
      yield* s;
    });
