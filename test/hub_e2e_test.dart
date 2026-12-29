// Gegen einen echten Mai Hub (nicht in CI):
//   cd app-hub/server && HUB_DATA_DIR=/tmp/hub HUB_SETUP_CODE=dev go run ./cmd/mai-hub
//   HUB_E2E_URL=http://localhost:8080 HUB_E2E_SETUP=dev flutter test test/hub_e2e_test.dart
import 'dart:io';
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:mai_hub_client/mai_hub_client.dart';
import 'package:mai_stay_in_touch/data/app_database.dart';
import 'package:mai_stay_in_touch/data/repositories/family_repository.dart';
import 'package:mai_stay_in_touch/data/repositories/people_repository.dart';
import 'package:mai_stay_in_touch/data/repositories/profile_repository.dart';
import 'package:mai_stay_in_touch/data/repositories/suggestion_repository.dart';
import 'package:mai_stay_in_touch/sync/hub_service.dart';

import 'helpers.dart';

class _App {
  _App(this.db)
    : profiles = ProfileRepository(db),
      hub = HubService(db);
  final AppDatabase db;
  final ProfileRepository profiles;
  final HubService hub;
  PeopleRepository get people => PeopleRepository(db, profiles: profiles);
  FamilyRepository get family => FamilyRepository(db, profiles: profiles);
  SuggestionRepository get suggestions => SuggestionRepository(db, profiles: profiles);
}

void main() {
  final url = Platform.environment['HUB_E2E_URL'];
  final setup = Platform.environment['HUB_E2E_SETUP'];

  test('Familie: Konto, Einladung, Familienkontakt, zweites Gerät', () async {
    // Die Test-Bindung ersetzt HTTP durch Attrappen – hier echtes Netz.
    HttpOverrides.global = null;
    final suffix = Random().nextInt(1 << 30).toRadixString(36);
    final alex = _App(testDb());
    final sam = _App(testDb());
    final alex2 = _App(testDb());
    addTearDown(() async {
      for (final a in [alex, sam, alex2]) {
        a.hub.dispose();
        await a.db.close();
      }
    });

    // Alex: erstes Konto (oder per Einrichtungscode), Familie gründen.
    await alex.profiles.activeId();
    await alex.hub.register(server: url!, handle: 'alex$suffix', setupCode: setup);
    final familyId = await alex.hub.createFamily('Familie Beispiel');
    final invite = await alex.hub.createInvite(familyId);
    expect(HubLink.tryParse(invite.encode()), isA<InviteLink>());

    // Oma teilen (Nummer bleibt bei Alex).
    final oma = await alex.people.add(name: 'Oma Beispiel', phone: '0171 1111111');
    await alex.family.share(oma);
    await alex.hub.syncNow();

    // Sam tritt per Einladung bei; Alex verpackt die Schlüssel beim Abgleich.
    await sam.profiles.activeId();
    await sam.hub.register(server: url, handle: 'sam$suffix', invite: invite);
    await alex.hub.syncNow();
    await sam.hub.syncNow();

    final offered = await sam.family.watchOffered().first;
    expect(offered.map((c) => c.name), ['Oma Beispiel']);
    final samOma = await sam.family.adopt(offered.single.id);
    expect((await sam.people.byId(samOma))!.phone, isNull);
    await sam.suggestions.note(samOma);
    await sam.hub.syncNow();
    await alex.hub.syncNow();
    final alexSelf = await alex.profiles.activeId();
    final notes = await alex.family.lastByOthers(alexSelf);
    expect(notes.values.single.at, isNotNull);
    // Sams Profil ist bei Alex bekannt (gemeinsamer hub-Bereich).
    final samProfile = await alex.profiles.byId(notes.values.single.profileId);
    expect(samProfile?.userId, isNotNull);

    // Zweites Gerät von Alex per Kopplungslink: bekommt auch die Nummer.
    final link = await alex.hub.createDeviceLink();
    await alex2.profiles.activeId();
    await alex2.hub.pair(link);
    final mine = await alex2.people.byId(oma);
    expect(mine?.phone, '0171 1111111');
    // Eigene Profile wurden zusammengeführt.
    final own = (await alex2.profiles.all()).where((p) => p.userId == alex.hub.account!.userId);
    expect(own.length, 1);
    expect((await alex2.people.byId(oma))!.profileId, own.single.id);
  }, skip: url == null ? 'HUB_E2E_URL nicht gesetzt' : false, timeout: const Timeout(Duration(minutes: 3)));
}
