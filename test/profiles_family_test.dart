import 'package:flutter_test/flutter_test.dart';
import 'package:mai_stay_in_touch/data/app_database.dart';
import 'package:mai_stay_in_touch/data/repositories/family_repository.dart';
import 'package:mai_stay_in_touch/data/repositories/people_repository.dart';
import 'package:mai_stay_in_touch/data/repositories/profile_repository.dart';
import 'package:mai_stay_in_touch/data/repositories/suggestion_repository.dart';
import 'package:mai_stay_in_touch/domain/importance.dart';

import 'helpers.dart';

/// Erfundener Beispielhaushalt „Alex“/„Sam“.
void main() {
  late AppDatabase db;
  late ProfileRepository profiles;
  late PeopleRepository people;
  late SuggestionRepository suggestions;
  late FamilyRepository family;
  final now = DateTime(2026, 10, 12, 9);

  setUp(() {
    db = testDb();
    profiles = ProfileRepository(db);
    people = PeopleRepository(db, profiles: profiles);
    family = FamilyRepository(db, profiles: profiles);
    suggestions = SuggestionRepository(db, profiles: profiles, family: family);
  });
  tearDown(() => db.close());

  group('Profile', () {
    test('legt beim ersten Zugriff „Ich“ an und merkt es als eigenes', () async {
      final id = await profiles.activeId();
      expect((await profiles.all()).single.id, id);
      expect(await profiles.selfId(), id);
      expect(await profiles.activeId(), id);
    });

    test('Kontakte, Vorschläge und Verlauf gehören dem aktiven Profil', () async {
      final me = await profiles.activeId();
      final alex = await people.add(name: 'Alex Beispiel', importance: Importance.often);
      final sam = await profiles.add(name: 'Sam');
      await profiles.setActive(sam);
      expect(await people.active(), isEmpty);
      expect((await suggestions.plan(now: now)).today, isNull);
      final kim = await people.add(name: 'Kim Test', importance: Importance.often);
      expect((await people.active()).single.id, kim);
      expect((await suggestions.ensureToday(now: now))!.personId, kim);
      await suggestions.note(kim, at: now);
      expect((await suggestions.watchHistory().first).single.person!.id, kim);

      await profiles.setActive(me);
      expect((await people.active()).single.id, alex);
      expect((await suggestions.ensureToday(now: now))!.personId, alex);
      expect(await suggestions.watchHistory().first, isEmpty);
      expect(await suggestions.contactsSince(now.subtract(const Duration(days: 1))), 0);
    });

    test('Aktive Kontaktliste wechselt mit dem Profil', () async {
      await people.add(name: 'Alex Beispiel');
      final sam = await profiles.add(name: 'Sam');
      final stream = people.watchAll().map((l) => l.map((v) => v.person.name).toList());
      final seen = <List<String>>[];
      final sub = stream.listen(seen.add);
      await Future<void>.delayed(const Duration(milliseconds: 100));
      await profiles.setActive(sam);
      await Future<void>.delayed(const Duration(milliseconds: 100));
      await sub.cancel();
      expect(seen.first, ['Alex Beispiel']);
      expect(seen.last, isEmpty);
    });

    test('eigenes und letztes Profil lassen sich nicht entfernen', () async {
      final me = await profiles.activeId();
      expect(await profiles.remove(me), isFalse);
      final sam = await profiles.add(name: 'Sam');
      await profiles.setActive(sam);
      final kim = await people.add(name: 'Kim Test');
      expect(await profiles.remove(sam), isTrue);
      expect(await profiles.activeId(), me);
      expect((await people.byId(kim))!.archived, isTrue);
    });

    test('Zusammenführen schreibt Verweise auf das andere Profil um', () async {
      final me = await profiles.activeId();
      final alex = await people.add(name: 'Alex Beispiel');
      final other = await profiles.add(name: 'Ich (Budget)');
      await profiles.mergeInto(me, other);
      expect((await people.byId(alex))!.profileId, other);
      expect(await profiles.activeId(), other);
      expect(await profiles.selfId(), other);
      expect((await profiles.byId(me))!.deleted, isTrue);
    });
  });

  group('Familienkontakte', () {
    test('Teilen ohne Nummer, Übernehmen durch ein anderes Profil', () async {
      final me = await profiles.activeId();
      final oma = await people.add(name: 'Oma Beispiel', phone: '0171 1111111');
      final fid = await family.share(oma);
      final fc = (await family.byId(fid))!;
      expect(fc.name, 'Oma Beispiel');
      expect(fc.sharedBy, me);
      expect(await family.watchOffered().first, isEmpty);

      final sam = await profiles.add(name: 'Sam');
      await profiles.setActive(sam);
      expect((await family.watchOffered().first).single.id, fid);
      final copy = await family.adopt(fid);
      final p = (await people.byId(copy))!;
      expect(p.phone, isNull);
      expect(p.profileId, sam);
      expect(p.familyContactId, fid);
      expect(await family.watchOffered().first, isEmpty);
    });

    test('Kontakt eines anderen zählt für die Auslosung, „Heute nicht“ bleibt privat', () async {
      final me = await profiles.activeId();
      final oma = await people.add(name: 'Oma Beispiel', importance: Importance.often);
      final fid = await family.share(oma);
      final sam = await profiles.add(name: 'Sam');
      await profiles.setActive(sam);
      final samOma = await family.adopt(fid);
      await suggestions.act(now, samOma, SuggestionAction.later, now: now);
      expect(await db.select(db.familyEvents).get(), isEmpty);
      await suggestions.note(samOma, at: now);
      expect((await db.select(db.familyEvents).get()).single.profileId, sam);

      await profiles.setActive(me);
      final others = await family.lastByOthers(me);
      expect(others[fid]!.profileId, sam);
      final facts = await suggestions.facts();
      expect(facts.single.lastContact, now);
    });

    test('Rückgängig nimmt den Familieneintrag zurück', () async {
      final oma = await people.add(name: 'Oma Beispiel');
      await family.share(oma);
      await suggestions.note(oma, at: now);
      final e = (await db.select(db.contactEvents).get()).single;
      await suggestions.deleteEvent(e.id);
      expect((await db.select(db.familyEvents).get()).single.deleted, isTrue);
    });

    test('Nicht mehr teilen entfernt den Familienkontakt des Teilenden', () async {
      final oma = await people.add(name: 'Oma Beispiel');
      final fid = await family.share(oma);
      await family.unshare(oma);
      expect((await people.byId(oma))!.familyContactId, isNull);
      expect((await family.byId(fid))!.deleted, isTrue);
    });
  });
}
