import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../domain/importance.dart';
import 'connection/connection.dart';

part 'app_database.g.dart';

// Alle Enums werden als Index gespeichert (`intEnum`): neue Werte nur hinten
// anhängen, nie umsortieren oder löschen.

/// Was mit einem Kontakt passiert ist.
enum EventKind {
  /// „Anrufen“ getippt (Wähl-App geöffnet).
  called,

  /// „WhatsApp“ getippt.
  messaged,

  /// „Heute nicht“.
  declined,

  /// Von Hand eingetragen („Wir haben gesprochen“, getroffen …).
  noted,
}

/// Stand des Tagesvorschlags.
enum SuggestionStatus {
  open,
  called,
  messaged,
  declined,

  /// Kontakt auf anderem Weg (von Hand eingetragen).
  noted;

  /// Angenommen: Kontakt kam zustande.
  bool get accepted =>
      this == called || this == messaged || this == noted;
}

/// Einstellungen als Schlüssel/Wert (tolerant lesen, siehe SettingKeys).
class LocalSettings extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column<Object>> get primaryKey => {key};
}

/// Kontakt in der App — aus dem Adressbuch übernommen oder von Hand angelegt.
@DataClassName('Person')
class People extends Table {
  TextColumn get id => text()();

  /// Schlüssel im Adressbuch des Geräts (Android: Lookup-Key, iOS:
  /// Identifier) zum Abgleich beim erneuten Import; `null` = von Hand.
  TextColumn get systemId => text().nullable()();
  TextColumn get name => text()();
  TextColumn get phone => text().nullable()();

  /// WhatsApp-Knopf anbieten.
  BoolColumn get whatsapp => boolean().withDefault(const Constant(true))();

  /// `null` = noch nicht eingeordnet (wird nicht vorgeschlagen).
  IntColumn get importance => intEnum<Importance>().nullable()();

  /// Pausiert bis einschließlich diesem Tag.
  DateTimeColumn get pausedUntil => dateTime().nullable()();
  TextColumn get note => text().nullable()();

  /// Aus der App entfernt — bleibt, damit ein erneuter Import ihn nicht
  /// wieder hinzufügt und der Verlauf erhalten bleibt.
  BoolColumn get archived => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  /// Profil, dem der Kontakt gehört (v2).
  TextColumn get profileId => text().withDefault(const Constant(''))();

  /// Mit der Familie geteilt: ID des Familienkontakts (v2), sonst `null`.
  TextColumn get familyContactId => text().nullable()();
  IntColumn get hubHlc => integer().withDefault(const Constant(0))();
  TextColumn get hubNode => text().withDefault(const Constant(''))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Verlauf: Anrufe, Nachrichten, „Heute nicht“, eingetragene Kontakte.
class ContactEvents extends Table {
  TextColumn get id => text()();
  TextColumn get personId => text()();
  IntColumn get kind => intEnum<EventKind>()();
  DateTimeColumn get at => dateTime()();

  /// Zugehöriger Tagesvorschlag, falls aus einem Vorschlag heraus.
  TextColumn get suggestionId => text().nullable()();

  /// Grabstein statt Löschen (v2, für den Abgleich).
  BoolColumn get deleted => boolean().withDefault(const Constant(false))();
  IntColumn get hubHlc => integer().withDefault(const Constant(0))();
  TextColumn get hubNode => text().withDefault(const Constant(''))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Tagesvorschläge. Pro Tag gilt der zuletzt angelegte; „Jemand anderen“
/// legt einen weiteren an.
class DailySuggestions extends Table {
  TextColumn get id => text()();

  /// Tagesschlüssel „2026-10-11“.
  TextColumn get day => text()();
  TextColumn get personId => text()();
  IntColumn get status => intEnum<SuggestionStatus>()();
  DateTimeColumn get createdAt => dateTime()();

  /// Profil, für das gezogen wurde (v2).
  TextColumn get profileId => text().withDefault(const Constant(''))();
  IntColumn get hubHlc => integer().withDefault(const Constant(0))();
  TextColumn get hubNode => text().withDefault(const Constant(''))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Nutzerprofile (v2) — gespiegelt aus dem gemeinsamen `hub`-Bereich des
/// Familienservers (Sammlung `profile`), ohne Server rein lokal.
@DataClassName('Profile')
class Profiles extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();

  /// Kürzel für Avatar/Uhr (1–2 Zeichen), leer = aus dem Namen.
  TextColumn get short => text().withDefault(const Constant(''))();

  /// Farbe als `#RRGGBB`, leer = automatisch.
  TextColumn get color => text().withDefault(const Constant(''))();

  /// `adult`, `child` oder `pet` (Protokoll § 9).
  TextColumn get kind => text().withDefault(const Constant('adult'))();

  /// Konto, dem das Profil gehört (`usr_…`); `null` = verwaltetes Profil.
  TextColumn get userId => text().nullable()();

  /// Unbekannte Felder anderer Apps (JSON), werden beim Hochladen erhalten.
  TextColumn get extra => text().withDefault(const Constant('{}'))();
  BoolColumn get deleted => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime()();
  IntColumn get hubHlc => integer().withDefault(const Constant(0))();
  TextColumn get hubNode => text().withDefault(const Constant(''))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Mit der Familie geteilter Kontakt („Oma anrufen“) — **ohne** Nummer (v2).
class FamilyContacts extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();

  /// Profil, das den Kontakt geteilt hat.
  TextColumn get sharedBy => text()();
  BoolColumn get deleted => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime()();
  IntColumn get hubHlc => integer().withDefault(const Constant(0))();
  TextColumn get hubNode => text().withDefault(const Constant(''))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Wer in der Familie wann Kontakt zu einem Familienkontakt hatte (v2).
class FamilyEvents extends Table {
  TextColumn get id => text()();
  TextColumn get familyContactId => text()();
  TextColumn get profileId => text()();
  IntColumn get kind => intEnum<EventKind>()();
  DateTimeColumn get at => dateTime()();
  BoolColumn get deleted => boolean().withDefault(const Constant(false))();
  IntColumn get hubHlc => integer().withDefault(const Constant(0))();
  TextColumn get hubNode => text().withDefault(const Constant(''))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Anmeldestand am Familienserver (`HubAccount.encode()`, v2). Liegt in
/// der verschlüsselten Datenbank, wird nie gesichert.
@DataClassName('HubAccountRow')
class HubAccounts extends Table {
  IntColumn get id => integer()();
  TextColumn get json => text()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Bekannte Spaces und Abhol-Stand (v2).
@DataClassName('HubSpaceRow')
class HubSpaces extends Table {
  TextColumn get spaceId => text()();
  TextColumn get app => text()();
  TextColumn get kind => text()();
  TextColumn get familyId => text().nullable()();
  IntColumn get cursor => integer().withDefault(const Constant(0))();

  @override
  Set<Column<Object>> get primaryKey => {spaceId};
}

/// Sync-Stand je Space und Datensatz (v2): letzte Server-Revision und das
/// zuletzt hochgeladene `hlc`. Ausstehend ist eine Zeile, deren `hub_hlc`
/// davon abweicht — so kann eine Zeile in mehreren Spaces liegen.
@DataClassName('HubRecordRow')
class HubRecords extends Table {
  TextColumn get spaceId => text()();
  TextColumn get collection => text()();
  TextColumn get key => text()();
  IntColumn get rev => integer().withDefault(const Constant(0))();
  IntColumn get pushedHlc => integer().withDefault(const Constant(0))();

  @override
  Set<Column<Object>> get primaryKey => {spaceId, collection, key};
}

@DriftDatabase(
  tables: [
    LocalSettings,
    People,
    ContactEvents,
    DailySuggestions,
    Profiles,
    FamilyContacts,
    FamilyEvents,
    HubAccounts,
    HubSpaces,
    HubRecords,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
    : super(executor ?? openAppDatabase());

  @override
  int get schemaVersion => 2;

  /// Tabellen, die nie in eine Sicherung gehören (Anmeldestand, Sync-Stand).
  List<TableInfo<Table, Object?>> get hubTables => [hubAccounts, hubSpaces, hubRecords];

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await _createIndexes();
    },
    // Schritte strikt aufsteigend: jeder Block bringt v(n-1) → v(n).
    // Beispiel: if (from < 2) { await m.addColumn(...); }
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        // v2: Profile, Familienkontakte, Familienserver.
        await m.addColumn(people, people.profileId);
        await m.addColumn(people, people.familyContactId);
        await m.addColumn(people, people.hubHlc);
        await m.addColumn(people, people.hubNode);
        await m.addColumn(contactEvents, contactEvents.deleted);
        await m.addColumn(contactEvents, contactEvents.hubHlc);
        await m.addColumn(contactEvents, contactEvents.hubNode);
        await m.addColumn(dailySuggestions, dailySuggestions.profileId);
        await m.addColumn(dailySuggestions, dailySuggestions.hubHlc);
        await m.addColumn(dailySuggestions, dailySuggestions.hubNode);
        await m.createTable(profiles);
        await m.createTable(familyContacts);
        await m.createTable(familyEvents);
        await m.createTable(hubAccounts);
        await m.createTable(hubSpaces);
        await m.createTable(hubRecords);
        // Bestand gehört dem ersten Profil „Ich“ (Name wird beim Start
        // übersetzt, siehe ProfileRepository.ensure).
        final id = const Uuid().v4();
        await customStatement(
          'INSERT INTO profiles (id, name, created_at) VALUES (?, ?, ?)',
          [id, '', DateTime.now().millisecondsSinceEpoch ~/ 1000],
        );
        await customStatement('UPDATE people SET profile_id = ?', [id]);
        await customStatement('UPDATE daily_suggestions SET profile_id = ?', [id]);
        await _createIndexes();
      }
    },
  );

  Future<void> _createIndexes() async {
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_contact_events_person '
      'ON contact_events (person_id, at)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_daily_suggestions_day '
      'ON daily_suggestions (day, created_at)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_people_system '
      'ON people (system_id)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_people_profile '
      'ON people (profile_id)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_family_events_contact '
      'ON family_events (family_contact_id, at)',
    );
  }
}
