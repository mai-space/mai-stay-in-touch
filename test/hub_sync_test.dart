import 'dart:convert';

import 'package:drift/drift.dart' show Value;
import 'package:flutter_test/flutter_test.dart';
import 'package:mai_hub_client/mai_hub_client.dart';
import 'package:mai_stay_in_touch/data/app_database.dart';
import 'package:mai_stay_in_touch/data/repositories/family_repository.dart';
import 'package:mai_stay_in_touch/data/repositories/people_repository.dart';
import 'package:mai_stay_in_touch/data/repositories/profile_repository.dart';
import 'package:mai_stay_in_touch/data/repositories/suggestion_repository.dart';
import 'package:mai_stay_in_touch/domain/importance.dart';
import 'package:mai_stay_in_touch/sync/clock.dart';
import 'package:mai_stay_in_touch/sync/hub_adapter.dart';

import 'helpers.dart';

/// Server im Speicher: speichert nur Chiffrate (wie der echte Hub) und
/// prüft `base_rev`. Krypto läuft echt im Client.
class _Server {
  final spaces = <String, Map<String, dynamic>>{};
  final wraps = <String, List<Map<String, dynamic>>>{};
  final records = <String, Map<String, Map<String, dynamic>>>{};
  final seq = <String, int>{};
}

class _FakeApi extends HubApi {
  _FakeApi(super.account, this.store);

  final _Server store;

  Map<String, dynamic> _space(String id) => {
    ...store.spaces[id]!,
    'epoch': 1,
    'seq': store.seq[id] ?? 0,
    'members': [
      {'user_id': account.userId, 'handle': account.handle},
    ],
    'missing_wraps': <String>[],
    'rotation_needed': false,
  };

  @override
  Future<List<Map<String, dynamic>>> spaces({String? app}) async => [
    for (final id in store.spaces.keys)
      if (app == null || store.spaces[id]!['app'] == app) _space(id),
  ];

  @override
  Future<Map<String, dynamic>> space(String id) async => _space(id);

  @override
  Future<Map<String, dynamic>> createSpace(Map<String, dynamic> body) async {
    final id = body['space_id'] as String;
    store.spaces[id] = {
      'space_id': id,
      'app': body['app'],
      'kind': body['kind'],
      'family_id': body['family_id'],
    };
    store.wraps[id] = (body['wraps'] as List).cast<Map<String, dynamic>>();
    return _space(id);
  }

  @override
  Future<List<Map<String, dynamic>>> wraps(String spaceId) async => store.wraps[spaceId]!;

  @override
  Future<PublicIdentity> userIdentity(String userId) async => account.identity.public;

  @override
  Future<Map<String, dynamic>> push(String spaceId, List<Map<String, dynamic>> changes) async {
    final recs = store.records.putIfAbsent(spaceId, () => {});
    final results = <Map<String, dynamic>>[];
    for (final c in changes) {
      final id = c['id'] as String;
      final cur = recs[id];
      if ((cur?['rev'] ?? 0) != c['base_rev']) {
        results.add({'id': id, 'status': 'conflict', 'current': cur});
        continue;
      }
      final rev = store.seq[spaceId] = (store.seq[spaceId] ?? 0) + 1;
      recs[id] = {
        'id': id,
        'rev': rev,
        'epoch': c['epoch'],
        'deleted': c['deleted'],
        'ciphertext': c['ciphertext'],
      };
      results.add({'id': id, 'status': 'ok', 'rev': rev});
    }
    return {'seq': store.seq[spaceId], 'results': results};
  }

  @override
  Future<Map<String, dynamic>> changes(String spaceId, int since, {int limit = 500}) async {
    final all = (store.records[spaceId] ?? {}).values.where((r) => (r['rev'] as int) > since).toList()
      ..sort((a, b) => (a['rev'] as int).compareTo(b['rev'] as int));
    return {
      'changes': all,
      'next': all.isEmpty ? since : all.last['rev'],
      'more': false,
    };
  }
}

/// Ein Gerät: eigene Datenbank, eigenes Hub-Gerät, gleiches Konto.
class _Device {
  _Device(this.db, this.sync);

  final AppDatabase db;
  final HubSync sync;

  Future<void> run() async {
    for (final s in await sync.api.spaces()) {
      await db.into(db.hubSpaces).insertOnConflictUpdate(
        HubSpacesCompanion.insert(
          spaceId: s['space_id'] as String,
          app: s['app'] as String,
          kind: s['kind'] as String,
          familyId: Value(s['family_id'] as String?),
        ),
      );
    }
    await sync.syncAll();
  }
}

void main() {
  late _Server server;
  late Identity identity;
  final dbs = <AppDatabase>[];

  setUp(() async {
    server = _Server();
    identity = await Identity.generate();
  });
  tearDown(() async {
    for (final db in dbs) {
      await db.close();
    }
    dbs.clear();
  });

  Future<_Device> device(String deviceId) async {
    final db = testDb();
    dbs.add(db);
    final acc = await HubAccount.create(
      server: 'https://hub.example.org',
      app: hubAppId,
      handle: 'alex',
      identity: identity,
    );
    acc.userId = 'usr_alex';
    acc.deviceId = deviceId;
    final sync = HubSync(
      _FakeApi(acc, server),
      DriftHubAdapter(db, deviceId: deviceId, userId: acc.userId),
      clock: clockOf(db),
    );
    await sync.ensureSpace(kind: 'personal');
    await sync.ensureSpace(kind: 'personal', app: 'hub');
    return _Device(db, sync);
  }

  test('zwei Geräte: Kontakte, Verlauf und Profile kommen an', () async {
    final a = await device('dev_a');
    final b = await device('dev_b');
    final pa = ProfileRepository(a.db);
    final peopleA = PeopleRepository(a.db, profiles: pa);
    final alex = await peopleA.add(
      name: 'Alex Beispiel',
      phone: '0171 1111111',
      importance: Importance.often,
    );
    await SuggestionRepository(a.db, profiles: pa).note(alex, at: DateTime(2026, 12, 1));
    await pa.add(name: 'Kim', kind: ProfileKind.child);
    await a.run();

    // Server sieht nur Chiffrat.
    final blob = jsonEncode(server.records);
    expect(blob, isNot(contains('Alex')));
    expect(blob, isNot(contains('0171')));

    await b.run();
    final person = await (b.db.select(b.db.people)..where((t) => t.id.equals(alex))).getSingle();
    expect(person.name, 'Alex Beispiel');
    expect(person.phone, '0171 1111111');
    expect(person.importance, Importance.often);
    expect((await b.db.select(b.db.contactEvents).get()).single.personId, alex);
    final profiles = await ProfileRepository(b.db).all();
    expect(profiles.map((p) => p.name), containsAll(['Ich', 'Kim']));
    expect(profiles.firstWhere((p) => p.name == 'Kim').kind, ProfileKind.child);

    // Nach dem Abgleich ist nichts mehr ausstehend – auch nicht auf B.
    for (final d in [a, b]) {
      for (final s in await d.sync.api.spaces()) {
        expect(await d.sync.adapter.pending(s['space_id'] as String), isEmpty);
      }
    }
  });

  test('gleichzeitige Änderung: neuere gewinnt auf beiden Geräten', () async {
    final a = await device('dev_a');
    final b = await device('dev_b');
    final alex = await PeopleRepository(a.db).add(name: 'Alex Beispiel');
    await a.run();
    await b.run();

    await PeopleRepository(a.db).update(alex, note: const Value('von A'));
    await Future<void>.delayed(const Duration(milliseconds: 5));
    await PeopleRepository(b.db).update(alex, note: const Value('von B'));
    await a.run();
    await b.run(); // Konflikt → B ist neuer → B gewinnt und lädt hoch
    await a.run();
    for (final d in [a, b]) {
      expect((await PeopleRepository(d.db).byId(alex))!.note, 'von B');
    }
  });

  test('Rückgängig im Verlauf kommt als Grabstein an', () async {
    final a = await device('dev_a');
    final b = await device('dev_b');
    final pa = ProfileRepository(a.db);
    final alex = await PeopleRepository(a.db, profiles: pa).add(name: 'Alex Beispiel');
    final sa = SuggestionRepository(a.db, profiles: pa);
    await sa.note(alex);
    await a.run();
    await b.run();
    final e = (await a.db.select(a.db.contactEvents).get()).single;
    await sa.deleteEvent(e.id);
    await a.run();
    await b.run();
    expect((await b.db.select(b.db.contactEvents).get()).single.deleted, isTrue);
  });

  test('Familien-Space bekommt nur Familienkontakte, nie Nummern', () async {
    final a = await device('dev_a');
    await a.sync.ensureSpace(kind: 'family', familyId: 'fam_1');
    final pa = ProfileRepository(a.db);
    final oma = await PeopleRepository(a.db, profiles: pa).add(
      name: 'Oma Beispiel',
      phone: '0171 1111111',
    );
    await FamilyRepository(a.db, profiles: pa).share(oma);
    await SuggestionRepository(a.db, profiles: pa).note(oma);
    await a.run();
    final family = server.spaces.values.firstWhere((s) => s['kind'] == 'family' && s['app'] == hubAppId);
    final adapter = a.sync.adapter as DriftHubAdapter;
    // Familien-Space: genau ein Kontakt und ein Eintrag hochgeladen.
    expect(server.records[family['space_id']]!.length, 2);
    final rows = await (a.db.select(a.db.hubRecords)
          ..where((t) => t.spaceId.equals(family['space_id'] as String)))
        .get();
    expect(rows.map((r) => r.collection).toSet(), {
      HubCollections.familyContacts,
      HubCollections.familyEvents,
    });
    expect(await adapter.roleOf(family['space_id'] as String), SpaceRole.family);
  });

  test('Profil im hub-Format, fremde Felder bleiben erhalten', () async {
    final a = await device('dev_a');
    final adapter = a.sync.adapter as DriftHubAdapter;
    final hubSpace = server.spaces.values.firstWhere((s) => s['app'] == 'hub')['space_id'] as String;
    await a.run();
    await adapter.applyRemote(
      hubSpace,
      RemoteRecord(
        collection: HubCollections.profile,
        key: 'prof_sam',
        hlc: clockOf(a.db).next(),
        node: 'dev_x',
        by: 'usr_sam',
        deleted: false,
        rev: 99,
        data: {'name': 'Sam', 'kind': 'adult', 'user_id': 'usr_sam', 'avatar_blob': 'blob_1'},
      ),
      apply: true,
    );
    final sam = (await ProfileRepository(a.db).byId('prof_sam'))!;
    expect(sam.userId, 'usr_sam');
    final data = adapter.profileData(sam);
    expect(data['avatar_blob'], 'blob_1');
    expect(data['name'], 'Sam');
    expect(await adapter.pending(hubSpace), isEmpty);
  });
}
