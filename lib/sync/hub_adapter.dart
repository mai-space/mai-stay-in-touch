import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:mai_hub_client/mai_hub_client.dart';

import '../data/app_database.dart';
import '../data/settings.dart';
import '../l10n/l10n.dart';
import 'clock.dart';

/// Kennung der App im Hub (`app` der Spaces, CLIENT-GUIDE § 6).
const hubAppId = 'stayintouch';

/// Rolle eines Space aus Sicht dieser App.
enum SpaceRole {
  /// Eigene Geräte: Kontakte (mit Nummern), Verlauf, Tagesvorschläge.
  personal,

  /// Familie: geteilte Kontakte **ohne** Nummern und der Familienverlauf.
  family,

  /// Gemeinsamer Bereich `hub` (Profile), persönlich bzw. Familie.
  hubPersonal,
  hubFamily,
  unknown;

  static SpaceRole of(String app, String kind) => switch ((app, kind)) {
    (hubAppId, 'personal') => SpaceRole.personal,
    (hubAppId, 'family') => SpaceRole.family,
    ('hub', 'personal') => SpaceRole.hubPersonal,
    ('hub', 'family') => SpaceRole.hubFamily,
    _ => SpaceRole.unknown,
  };

  bool get isHub => this == hubPersonal || this == hubFamily;
}

/// Sammlungen (= Tabellennamen, nie umbenennen).
abstract final class HubCollections {
  static const people = 'people';
  static const contactEvents = 'contact_events';
  static const dailySuggestions = 'daily_suggestions';
  static const familyContacts = 'family_contacts';
  static const familyEvents = 'family_events';

  /// Gemeinsamer Bereich `hub` (Protokoll § 9).
  static const profile = 'profile';
  static const family = 'family';
}

/// Eine synchronisierte Tabelle: Zeile ⇄ JSON (`d`).
class _SyncTable<D extends DataClass> {
  _SyncTable(
    this.collection,
    this.table,
    this.fromJson, {
    required this.defaults,
    this.hasDeleted = true,
  });

  final String collection;
  final TableInfo<Table, D> table;
  final D Function(Map<String, dynamic>) fromJson;

  /// Werte für Felder, die eine ältere Version nicht mitschickt.
  final Map<String, dynamic> Function() defaults;
  final bool hasDeleted;

  Future<void> upsert(AppDatabase db, Map<String, dynamic> json) =>
      db.into(table).insertOnConflictUpdate(fromJson(json) as Insertable<D>);

  GeneratedColumn<String> get _id =>
      table.columnsByName['id']! as GeneratedColumn<String>;
  GeneratedColumn<String> get _node =>
      table.columnsByName['hub_node']! as GeneratedColumn<String>;
}

/// Verbindet [HubSync] mit der lokalen Datenbank (CLIENT-GUIDE § 5).
///
/// Statt `hub_rev`/`hub_dirty` je Zeile steht der Sync-Stand in
/// `hub_records` je Space — eine Zeile kann so in mehreren Spaces liegen
/// (z. B. Profile im persönlichen und im Familien-`hub`-Space).
/// Ausstehend ist eine Zeile, die zuletzt **hier** geändert wurde
/// (`hub_node = ''`) und deren `hub_hlc` noch nicht hochgeladen ist.
class DriftHubAdapter implements HubSyncAdapter {
  DriftHubAdapter(this.db, {required this.deviceId, this.userId = ''});

  final AppDatabase db;

  /// `device_id` dieses Geräts beim Hub (für den Gleichstand).
  final String deviceId;

  /// Eigenes Konto (für `managed_by` neuer Profile).
  final String userId;

  late final Map<String, _SyncTable> _tables = {
    HubCollections.people: _SyncTable<Person>(
      HubCollections.people,
      db.people,
      Person.fromJson,
      hasDeleted: false,
      defaults: () => {
        'systemId': null,
        'phone': null,
        'whatsapp': true,
        'importance': null,
        'pausedUntil': null,
        'note': null,
        'archived': false,
        'profileId': '',
        'familyContactId': null,
        'createdAt': 0,
        'updatedAt': 0,
        'name': '',
      },
    ),
    HubCollections.contactEvents: _SyncTable<ContactEvent>(
      HubCollections.contactEvents,
      db.contactEvents,
      ContactEvent.fromJson,
      defaults: () => {
        'personId': '',
        'kind': EventKind.noted.index,
        'at': 0,
        'suggestionId': null,
        'deleted': false,
      },
    ),
    HubCollections.dailySuggestions: _SyncTable<DailySuggestion>(
      HubCollections.dailySuggestions,
      db.dailySuggestions,
      DailySuggestion.fromJson,
      hasDeleted: false,
      defaults: () => {
        'day': '',
        'personId': '',
        'status': SuggestionStatus.open.index,
        'createdAt': 0,
        'profileId': '',
      },
    ),
    HubCollections.familyContacts: _SyncTable<FamilyContact>(
      HubCollections.familyContacts,
      db.familyContacts,
      FamilyContact.fromJson,
      defaults: () => {
        'name': '',
        'sharedBy': '',
        'deleted': false,
        'createdAt': 0,
      },
    ),
    HubCollections.familyEvents: _SyncTable<FamilyEvent>(
      HubCollections.familyEvents,
      db.familyEvents,
      FamilyEvent.fromJson,
      defaults: () => {
        'familyContactId': '',
        'profileId': '',
        'kind': EventKind.noted.index,
        'at': 0,
        'deleted': false,
      },
    ),
  };

  static List<String> collectionsOf(SpaceRole role) => switch (role) {
    SpaceRole.personal => [
      HubCollections.people,
      HubCollections.contactEvents,
      HubCollections.dailySuggestions,
    ],
    SpaceRole.family => [HubCollections.familyContacts, HubCollections.familyEvents],
    SpaceRole.hubPersonal => [HubCollections.profile],
    SpaceRole.hubFamily => [HubCollections.profile, HubCollections.family],
    SpaceRole.unknown => const [],
  };

  Future<SpaceRole> roleOf(String spaceId) async {
    final row = await (db.select(
      db.hubSpaces,
    )..where((t) => t.spaceId.equals(spaceId))).getSingleOrNull();
    return row == null ? SpaceRole.unknown : SpaceRole.of(row.app, row.kind);
  }

  // --- Abhol-Stand ---

  @override
  Future<int> cursor(String spaceId) async =>
      (await (db.select(
        db.hubSpaces,
      )..where((t) => t.spaceId.equals(spaceId))).getSingleOrNull())?.cursor ??
      0;

  @override
  Future<void> saveCursor(String spaceId, int cursor) =>
      (db.update(db.hubSpaces)..where((t) => t.spaceId.equals(spaceId))).write(
        HubSpacesCompanion(cursor: Value(cursor)),
      );

  // --- Hochladen ---

  Future<Map<String, HubRecordRow>> _records(String spaceId, String collection) async => {
    for (final r in await (db.select(db.hubRecords)
          ..where((t) => t.spaceId.equals(spaceId) & t.collection.equals(collection)))
        .get())
      r.key: r,
  };

  @override
  Future<List<LocalRecord>> pending(String spaceId) async {
    final role = await roleOf(spaceId);
    final out = <LocalRecord>[];
    for (final c in collectionsOf(role)) {
      final records = await _records(spaceId, c);
      if (c == HubCollections.profile) {
        for (final p in await (db.select(
          db.profiles,
        )..where((t) => t.hubNode.equals(''))).get()) {
          final r = records[p.id];
          if (r != null && r.pushedHlc == p.hubHlc) continue;
          out.add(LocalRecord(
            collection: c,
            key: p.id,
            hlc: _hlcOf(p.hubHlc),
            baseRev: r?.rev ?? 0,
            deleted: p.deleted,
            data: profileData(p),
          ));
        }
        continue;
      }
      if (c == HubCollections.family) {
        final s = Settings(db);
        final hlc = await s.number(SettingKeys.hubFamilyHlc, 0);
        final r = records['main'];
        if (hlc == 0 || r?.pushedHlc == hlc) continue;
        out.add(LocalRecord(
          collection: c,
          key: 'main',
          hlc: hlc,
          baseRev: r?.rev ?? 0,
          data: {'name': await s.get(SettingKeys.hubFamilyName) ?? ''},
        ));
        continue;
      }
      final t = _tables[c]!;
      final rows = await (db.select(t.table)..where((_) => t._node.equals(''))).get();
      for (final row in rows) {
        final json = row.toJson();
        final key = json['id'] as String;
        final hlc = json['hubHlc'] as int;
        final r = records[key];
        if (r != null && r.pushedHlc == hlc) continue;
        out.add(LocalRecord(
          collection: c,
          key: key,
          hlc: _hlcOf(hlc),
          baseRev: r?.rev ?? 0,
          deleted: t.hasDeleted && json['deleted'] == true,
          data: _strip(json),
        ));
      }
    }
    return out;
  }

  /// Zeilen aus der Zeit vor dem Sync (hlc 0) bekommen beim ersten
  /// Hochladen einen Zeitstempel, damit fremde Stände nicht verlieren.
  int _hlcOf(int hlc) => hlc == 0 ? 1 : hlc;

  static Map<String, dynamic> _strip(Map<String, dynamic> json) =>
      Map.of(json)
        ..remove('id')
        ..remove('hubHlc')
        ..remove('hubNode');

  /// Profil im Format des gemeinsamen `hub`-Bereichs (Protokoll § 9);
  /// Felder anderer Apps aus `extra` bleiben erhalten.
  Map<String, dynamic> profileData(Profile p) {
    Map<String, dynamic> extra;
    try {
      extra = (jsonDecode(p.extra) as Map).cast<String, dynamic>();
    } catch (_) {
      extra = {};
    }
    return {
      ...extra,
      'name': p.name.isEmpty ? AppLocale.strings.profileMe : p.name,
      'short': p.short,
      'color': p.color,
      'kind': p.kind,
      'user_id': p.userId,
      'managed_by':
          extra['managed_by'] ??
          (p.userId == null && userId.isNotEmpty ? [userId] : const []),
    };
  }

  @override
  Future<void> markPushed(
    String spaceId,
    String collection,
    String key,
    int rev,
    int hlc,
  ) async {
    // Zeilen mit hlc 0 wurden als 1 hochgeladen (siehe _hlcOf).
    var local = hlc;
    if (hlc == 1) {
      final v = await localVersion(spaceId, collection, key);
      if (v != null && v.hlc == 0) local = 0;
    }
    await db.into(db.hubRecords).insertOnConflictUpdate(
      HubRecordsCompanion.insert(
        spaceId: spaceId,
        collection: collection,
        key: key,
        rev: Value(rev),
        pushedHlc: Value(local),
      ),
    );
  }

  // --- Abholen ---

  @override
  Future<LocalVersion?> localVersion(
    String spaceId,
    String collection,
    String key,
  ) async {
    int? hlc;
    String node = '';
    if (collection == HubCollections.profile) {
      final p = await (db.select(
        db.profiles,
      )..where((t) => t.id.equals(key))).getSingleOrNull();
      if (p == null) return null;
      hlc = p.hubHlc;
      node = p.hubNode;
    } else if (collection == HubCollections.family) {
      final v = await Settings(db).number(SettingKeys.hubFamilyHlc, 0);
      if (v == 0) return null;
      hlc = v;
    } else {
      final t = _tables[collection];
      if (t == null) return null;
      final row = await (db.select(
        t.table,
      )..where((_) => t._id.equals(key))).getSingleOrNull();
      if (row == null) return null;
      final json = row.toJson();
      hlc = json['hubHlc'] as int;
      node = json['hubNode'] as String;
    }
    return LocalVersion(hlc, node.isEmpty ? deviceId : node);
  }

  @override
  Future<void> applyRemote(
    String spaceId,
    RemoteRecord r, {
    required bool apply,
  }) async {
    clockOf(db).observe(r.hlc);
    final known = await (db.select(db.hubRecords)
          ..where(
            (t) =>
                t.spaceId.equals(spaceId) &
                t.collection.equals(r.collection) &
                t.key.equals(r.key),
          ))
        .getSingleOrNull();
    final role = await roleOf(spaceId);
    final mine = collectionsOf(role).contains(r.collection);
    if (apply && mine) {
      try {
        await _write(r);
      } catch (_) {
        // Unlesbarer Stand (andere App-Version): Zeile unverändert lassen.
        apply = false;
      }
    }
    await db.into(db.hubRecords).insertOnConflictUpdate(
      HubRecordsCompanion.insert(
        spaceId: spaceId,
        collection: r.collection,
        key: r.key,
        rev: Value(r.rev),
        pushedHlc: Value(apply && mine ? r.hlc : known?.pushedHlc ?? 0),
      ),
    );
  }

  String _remoteNode(RemoteRecord r) => r.node.isEmpty ? '?' : r.node;

  Future<void> _write(RemoteRecord r) async {
    if (r.collection == HubCollections.profile) return _writeProfile(r);
    if (r.collection == HubCollections.family) {
      if (r.deleted) return;
      final s = Settings(db);
      await s.set(SettingKeys.hubFamilyName, '${r.data['name'] ?? ''}');
      await s.set(SettingKeys.hubFamilyHlc, '${r.hlc}');
      return;
    }
    final t = _tables[r.collection]!;
    final existing = await (db.select(
      t.table,
    )..where((_) => t._id.equals(r.key))).getSingleOrNull();
    if (r.deleted) {
      if (existing == null) return;
      final json = existing.toJson();
      if (t.hasDeleted) {
        json['deleted'] = true;
      } else if (r.collection == HubCollections.people) {
        json['archived'] = true;
      } else {
        await (db.delete(t.table)..where((_) => t._id.equals(r.key))).go();
        return;
      }
      json['hubHlc'] = r.hlc;
      json['hubNode'] = _remoteNode(r);
      await t.upsert(db, json);
      return;
    }
    final json = <String, dynamic>{
      ...t.defaults(),
      ...?existing?.toJson(),
      ..._known(t, r.data),
      'id': r.key,
      'hubHlc': r.hlc,
      'hubNode': _remoteNode(r),
    };
    await t.upsert(db, json);
  }

  /// Nur Felder übernehmen, die die Tabelle kennt (andere Versionen!).
  Map<String, dynamic> _known(_SyncTable t, Map<String, dynamic> data) {
    final names = t.defaults().keys.toSet();
    return {
      for (final e in data.entries)
        if (names.contains(e.key)) e.key: e.value,
    };
  }

  static const _profileFields = {'name', 'short', 'color', 'kind', 'user_id'};

  Future<void> _writeProfile(RemoteRecord r) async {
    final existing = await (db.select(
      db.profiles,
    )..where((t) => t.id.equals(r.key))).getSingleOrNull();
    if (r.deleted) {
      if (existing == null) return;
      await (db.update(db.profiles)..where((t) => t.id.equals(r.key))).write(
        ProfilesCompanion(
          deleted: const Value(true),
          hubHlc: Value(r.hlc),
          hubNode: Value(_remoteNode(r)),
        ),
      );
      return;
    }
    final d = r.data;
    final extra = {
      for (final e in d.entries)
        if (!_profileFields.contains(e.key)) e.key: e.value,
    };
    String str(String k, String fallback) => d[k] is String ? d[k] as String : fallback;
    await db.into(db.profiles).insertOnConflictUpdate(
      ProfilesCompanion.insert(
        id: r.key,
        name: str('name', existing?.name ?? ''),
        short: Value(str('short', existing?.short ?? '')),
        color: Value(str('color', existing?.color ?? '')),
        kind: Value(str('kind', existing?.kind ?? 'adult')),
        userId: Value(d['user_id'] is String ? d['user_id'] as String : null),
        extra: Value(jsonEncode(extra)),
        deleted: const Value(false),
        createdAt: existing?.createdAt ?? DateTime.now(),
        hubHlc: Value(r.hlc),
        hubNode: Value(_remoteNode(r)),
      ),
    );
  }
}
