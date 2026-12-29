import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../sync/clock.dart';
import '../app_database.dart';
import '../streams.dart';
import 'profile_repository.dart';

const _uuid = Uuid();

/// Letzter Kontakt eines anderen Profils zu einem Familienkontakt.
class FamilyContactNote {
  const FamilyContactNote(this.profileId, this.at, this.kind);

  final String profileId;
  final DateTime at;
  final EventKind kind;
}

/// Familienkontakte („Oma anrufen“): ein Profil teilt einen Kontakt **ohne**
/// Nummer, andere Profile übernehmen ihn mit eigener Nummer. Wer wann
/// angerufen oder geschrieben hat, sehen alle — so ruft nicht die ganze
/// Familie am selben Tag an. „Heute nicht“ bleibt privat.
///
/// Funktioniert auch ohne Server zwischen Profilen auf einem Gerät; mit
/// Familienserver im Familien-Space der App.
class FamilyRepository {
  FamilyRepository(this.db, {ProfileRepository? profiles})
    : profiles = profiles ?? ProfileRepository(db);

  final AppDatabase db;
  final ProfileRepository profiles;

  Future<FamilyContact?> byId(String id) => (db.select(
    db.familyContacts,
  )..where((t) => t.id.equals(id))).getSingleOrNull();

  /// Kontakt mit der Familie teilen (Name, keine Nummer).
  Future<String> share(String personId) => db.transaction(() async {
    final person = await (db.select(
      db.people,
    )..where((t) => t.id.equals(personId))).getSingle();
    final existing = person.familyContactId;
    if (existing != null) {
      final fc = await byId(existing);
      if (fc != null && !fc.deleted) return existing;
    }
    final id = _uuid.v4();
    await db.into(db.familyContacts).insert(
      FamilyContactsCompanion.insert(
        id: id,
        name: person.name,
        sharedBy: person.profileId,
        createdAt: DateTime.now(),
        hubHlc: Value(stamp(db)),
      ),
    );
    await _link(personId, id);
    return id;
  });

  /// Nicht mehr teilen. Hat dieses Profil geteilt und nutzt sonst niemand
  /// den Kontakt, verschwindet er für alle.
  Future<void> unshare(String personId) => db.transaction(() async {
    final person = await (db.select(
      db.people,
    )..where((t) => t.id.equals(personId))).getSingle();
    final fid = person.familyContactId;
    if (fid == null) return;
    await _link(personId, null);
    final fc = await byId(fid);
    if (fc == null || fc.sharedBy != person.profileId) return;
    await (db.update(db.familyContacts)..where((t) => t.id.equals(fid))).write(
      FamilyContactsCompanion(
        deleted: const Value(true),
        hubHlc: Value(stamp(db)),
        hubNode: const Value(''),
      ),
    );
  });

  Future<void> _link(String personId, String? familyContactId) =>
      (db.update(db.people)..where((t) => t.id.equals(personId))).write(
        PeopleCompanion(
          familyContactId: Value(familyContactId),
          updatedAt: Value(DateTime.now()),
          hubHlc: Value(stamp(db)),
          hubNode: const Value(''),
        ),
      );

  /// Familienkontakte, die das aktive Profil noch nicht übernommen hat.
  Stream<List<FamilyContact>> watchOffered() =>
      switchMap(profiles.watchActiveId(), (pid) {
        final q = db.select(db.familyContacts)
          ..where((t) => t.deleted.equals(false))
          ..orderBy([(t) => OrderingTerm(expression: t.name.collate(Collate.noCase))]);
        return q.watch().asyncMap((list) async {
          final linked = {
            for (final p in await (db.select(
              db.people,
            )..where((t) => t.profileId.equals(pid) & t.familyContactId.isNotNull())).get())
              p.familyContactId!,
          };
          return [for (final c in list) if (!linked.contains(c.id)) c];
        });
      });

  /// Familienkontakt übernehmen: legt einen eigenen Kontakt ohne Nummer an.
  Future<String> adopt(String familyContactId) async {
    final fc = await byId(familyContactId);
    if (fc == null) throw StateError('Familienkontakt fehlt');
    final pid = await profiles.activeId();
    final id = _uuid.v4();
    final now = DateTime.now();
    await db.into(db.people).insert(
      PeopleCompanion.insert(
        id: id,
        name: fc.name,
        createdAt: now,
        updatedAt: now,
        profileId: Value(pid),
        familyContactId: Value(familyContactId),
        hubHlc: Value(stamp(db)),
      ),
    );
    return id;
  }

  /// Spiegelt einen eigenen Kontakt in den Familienverlauf (gleiche ID wie
  /// der Eintrag im eigenen Verlauf). „Heute nicht“ bleibt privat.
  Future<void> mirror(ContactEvent e, Person person) async {
    final fid = person.familyContactId;
    if (fid == null || e.kind == EventKind.declined) return;
    await db.into(db.familyEvents).insertOnConflictUpdate(
      FamilyEventsCompanion.insert(
        id: e.id,
        familyContactId: fid,
        profileId: person.profileId,
        kind: e.kind,
        at: e.at,
        deleted: Value(e.deleted),
        hubHlc: Value(stamp(db)),
        hubNode: const Value(''),
      ),
    );
  }

  /// Gespiegelten Eintrag zurücknehmen (Rückgängig im Verlauf).
  Future<void> unmirror(String eventId) =>
      (db.update(db.familyEvents)..where((t) => t.id.equals(eventId))).write(
        FamilyEventsCompanion(
          deleted: const Value(true),
          hubHlc: Value(stamp(db)),
          hubNode: const Value(''),
        ),
      );

  /// Letzter Kontakt **anderer** Profile je Familienkontakt.
  Future<Map<String, FamilyContactNote>> lastByOthers(String profileId) async {
    final rows = await (db.select(db.familyEvents)
          ..where((t) => t.deleted.equals(false) & t.profileId.equals(profileId).not())
          ..orderBy([(t) => OrderingTerm(expression: t.at)]))
        .get();
    return {
      for (final e in rows)
        e.familyContactId: FamilyContactNote(e.profileId, e.at, e.kind),
    };
  }
}
