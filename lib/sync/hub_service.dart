import 'dart:async';
import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:mai_hub_client/mai_hub_client.dart';

import '../data/app_database.dart';
import '../data/repositories/profile_repository.dart';
import '../data/settings.dart';
import 'clock.dart';
import 'hub_adapter.dart';

/// Stand der Verbindung zum Familienserver (für die Oberfläche).
@immutable
class HubStatus {
  const HubStatus({
    this.connected = false,
    this.server = '',
    this.handle = '',
    this.syncing = false,
    this.lastSync,
    this.error,
    this.identityChanged,
  });

  final bool connected;
  final String server;
  final String handle;
  final bool syncing;
  final DateTime? lastSync;

  /// Letzter Fehler (technisch, nur zur Anzeige).
  final String? error;

  /// Ein Familienmitglied hat eine neue Identität — Nutzer muss bestätigen.
  final String? identityChanged;

  HubStatus copyWith({
    bool? syncing,
    DateTime? lastSync,
    Object? error = _keep,
    Object? identityChanged = _keep,
  }) => HubStatus(
    connected: connected,
    server: server,
    handle: handle,
    syncing: syncing ?? this.syncing,
    lastSync: lastSync ?? this.lastSync,
    error: error == _keep ? this.error : error as String?,
    identityChanged: identityChanged == _keep
        ? this.identityChanged
        : identityChanged as String?,
  );
}

const _keep = Object();

/// Ungültige Eingabe beim Verbinden (Meldung für die Oberfläche).
class HubSetupException implements Exception {
  const HubSetupException(this.reason);

  /// `server` (nicht erreichbar/kein Mai Hub), `protocol`, `link`.
  final String reason;
  @override
  String toString() => 'HubSetupException($reason)';
}

/// Familienserver (Mai Hub): Verbinden, Abgleich, Familie, KI.
///
/// Ohne eingetragenen Server baut die App **keine** Netzverbindung auf.
/// Verbindungen gehen nur an die Adresse aus dem Anmeldestand.
class HubService {
  HubService(this.db, {ProfileRepository? profiles, this.deviceName = 'Android'})
    : profiles = profiles ?? ProfileRepository(db);

  final AppDatabase db;
  final ProfileRepository profiles;
  final String deviceName;

  final status = ValueNotifier<HubStatus>(const HubStatus());

  HubAccount? _account;
  HubApi? _api;
  HubSync? _sync;
  bool _spacesReady = false;
  Future<void>? _running;
  bool _again = false;
  Timer? _debounce;
  Timer? _periodic;
  StreamSubscription<void>? _changes;

  Settings get _settings => Settings(db);
  HubAccount? get account => _account;
  HubApi? get api => _api;
  bool get connected => _account != null;

  /// Gespeicherten Anmeldestand laden (beim Start).
  Future<void> load() async {
    final clock = await _settings.number(SettingKeys.hubClock, 0);
    clockOf(db).observe(clock);
    final row = await (db.select(db.hubAccounts)..where((t) => t.id.equals(1)))
        .getSingleOrNull();
    if (row == null) return;
    try {
      _use(await HubAccount.decode(row.json));
    } catch (e) {
      debugPrint('Anmeldestand unlesbar: $e');
      return;
    }
    final last = await _settings.number(SettingKeys.hubLastSync, 0);
    status.value = HubStatus(
      connected: true,
      server: _account!.server,
      handle: _account!.handle,
      lastSync: last == 0 ? null : DateTime.fromMillisecondsSinceEpoch(last),
    );
  }

  void _use(HubAccount acc) {
    _account = acc;
    _api = HubApi(acc);
    _sync = HubSync(
      _api!,
      DriftHubAdapter(db, deviceId: acc.deviceId, userId: acc.userId),
      clock: clockOf(db),
    );
    _spacesReady = false;
  }

  Future<void> _saveAccount() async {
    final acc = _account;
    if (acc == null) return;
    await db.into(db.hubAccounts).insertOnConflictUpdate(
      HubAccountsCompanion.insert(id: const Value(1), json: acc.encode()),
    );
  }

  /// Adresse vereinheitlichen (ohne `/` am Ende, Standard https).
  static String normalizeServer(String raw) {
    var s = raw.trim().replaceAll(RegExp(r'/+$'), '');
    if (!s.contains('://')) s = 'https://$s';
    return s;
  }

  /// Prüft, ob unter [server] ein passender Mai Hub läuft.
  static Future<Map<String, dynamic>> check(String server) async {
    final Map<String, dynamic> info;
    try {
      info = await HubApi.info(server);
    } catch (_) {
      throw const HubSetupException('server');
    }
    final crypto = (info['crypto'] as List?) ?? const [];
    if (info['protocol'] != 1 || !crypto.contains('mai-hub-1')) {
      throw const HubSetupException('protocol');
    }
    return info;
  }

  /// Neues Konto (erstes Konto mit Einrichtungscode oder per Einladung).
  Future<void> register({
    required String server,
    required String handle,
    String? setupCode,
    InviteLink? invite,
  }) async {
    final url = normalizeServer(invite?.server ?? server);
    await check(url);
    final acc = await HubAccount.create(
      server: url,
      app: hubAppId,
      handle: handle.trim().toLowerCase(),
      identity: await Identity.generate(),
    );
    await HubApi.register(
      acc,
      setupCode: setupCode,
      inviteCode: invite?.code,
      deviceName: deviceName,
    );
    await _connected(acc);
    if (invite != null) await _verifyInviter(invite);
  }

  /// Weiteres Gerät/weitere Mai-App eines bestehenden Kontos
  /// (`maihub:1/link?…` aus einer anderen Mai-App oder als QR-Code).
  Future<void> pair(DeviceLink link) async {
    await check(link.server);
    final secret = await HubApi.fetchLink(link);
    await _enroll(link.server, secret);
  }

  /// Wiederherstellung mit dem Wiederherstellungsschlüssel.
  Future<void> recover({
    required String server,
    required String handle,
    required String recoveryKey,
  }) async {
    final url = normalizeServer(server);
    await check(url);
    final secret = await HubApi.recover(url, handle.trim().toLowerCase(), recoveryKey);
    await _enroll(url, secret);
  }

  Future<void> _enroll(String server, Map<String, dynamic> secret) async {
    final acc = await HubAccount.create(
      server: server,
      app: hubAppId,
      handle: secret['handle'] as String,
      identity: await Identity.fromSecret(secret),
    );
    acc.userId = secret['user_id'] as String;
    await HubApi.enroll(acc, deviceName: deviceName);
    await _connected(acc);
  }

  Future<void> _connected(HubAccount acc) async {
    _use(acc);
    await _saveAccount();
    // Eigenes Profil gehört jetzt zu diesem Konto.
    final self = await profiles.selfId();
    final p = await profiles.byId(self);
    if (p != null && p.userId != acc.userId) {
      await profiles.update(self, userId: Value(acc.userId));
    }
    status.value = HubStatus(connected: true, server: acc.server, handle: acc.handle);
    await syncNow();
  }

  /// Einladender prüfen: Sicherheitscode aus dem QR-Code gegen die
  /// Identitäten der Familien-Admins; Treffer gilt als bestätigt.
  Future<void> _verifyInviter(InviteLink invite) async {
    final fp = invite.fingerprint.replaceAll(' ', '');
    if (fp.isEmpty) return;
    for (final f in await _api!.families()) {
      for (final m in (f['members'] as List).cast<Map<String, dynamic>>()) {
        final id = PublicIdentity.fromJson((m['identity'] as Map).cast<String, dynamic>());
        if ((await id.fingerprint()).replaceAll(' ', '') == fp) {
          _account!.pin(m['user_id'] as String, id, verified: true);
        }
      }
    }
    await _saveAccount();
  }

  /// Bestehendes Konto tritt einer Familie bei.
  Future<void> joinFamily(InviteLink invite) async {
    await _api!.acceptInvite(invite.code);
    _spacesReady = false;
    await _verifyInviter(invite);
    await syncNow();
  }

  /// Sicherheitscode des eigenen Kontos (zum Vergleichen).
  Future<String> fingerprint() => _account!.identity.public.fingerprint();

  Future<String> setupRecovery() => _api!.setupRecovery();

  Future<DeviceLink> createDeviceLink() => _api!.createDeviceLink();

  Future<List<Map<String, dynamic>>> families() => _api!.families();

  /// Neue Familie; das Konto wird admin. Name liegt verschlüsselt im
  /// `hub`-Familien-Space.
  Future<String> createFamily(String name) async {
    final f = await _api!.createFamily();
    final id = f['family_id'] as String;
    await _sync!.ensureSpace(kind: 'family', familyId: id, app: 'hub');
    await _settings.set(SettingKeys.hubFamilyName, name.trim());
    await _settings.set(SettingKeys.hubFamilyHlc, '${stamp(db)}');
    _spacesReady = false;
    await syncNow();
    return id;
  }

  Future<InviteLink> createInvite(String familyId) async => _api!.createInvite(
    familyId,
    familyName: await _settings.get(SettingKeys.hubFamilyName) ?? '',
  );

  /// KI für diese App in der Familie freigeben/sperren (nur admin).
  Future<void> setAiAllowed(Map<String, dynamic> family, bool allowed) async {
    final apps = {
      ...(((family['settings'] as Map?)?['ai_apps'] as List?) ?? const []).cast<String>(),
    };
    allowed ? apps.add(hubAppId) : apps.remove(hubAppId);
    await _api!.setFamilySettings(family['family_id'] as String, aiApps: apps.toList());
  }

  /// Neue Identität eines Mitglieds nach Bestätigung übernehmen.
  Future<void> acceptChangedIdentity(String userId) async {
    final id = await _api!.userIdentity(userId);
    _account!.acceptChangedIdentity(userId, id);
    await _saveAccount();
    status.value = status.value.copyWith(identityChanged: null);
    await syncNow();
  }

  /// Verbindung trennen. Daten bleiben auf dem Gerät; Sync-Stand und
  /// Anmeldung werden gelöscht.
  Future<void> disconnect() async {
    stop();
    await db.transaction(() async {
      await db.delete(db.hubAccounts).go();
      await db.delete(db.hubSpaces).go();
      await db.delete(db.hubRecords).go();
    });
    await _settings.set(SettingKeys.hubLastSync, '0');
    _account = null;
    _api = null;
    _sync = null;
    status.value = const HubStatus();
  }

  // --- Abgleich ---

  /// Abgleich beim Öffnen, nach lokalen Änderungen (entprellt) und alle
  /// 15 Minuten, solange die App offen ist.
  void start() {
    _changes ??= db
        .tableUpdates(
          TableUpdateQuery.onAllTables([
            db.people,
            db.contactEvents,
            db.dailySuggestions,
            db.profiles,
            db.familyContacts,
            db.familyEvents,
          ]),
        )
        .listen((_) => _schedule());
    _periodic ??= Timer.periodic(const Duration(minutes: 15), (_) => sync());
    sync();
  }

  void stop() {
    _debounce?.cancel();
    _periodic?.cancel();
    _periodic = null;
    _changes?.cancel();
    _changes = null;
  }

  void _schedule() {
    if (!connected || _running != null) return;
    _debounce?.cancel();
    _debounce = Timer(const Duration(seconds: 2), sync);
  }

  /// Abgleich anstoßen (Fehler landen im Status).
  Future<void> sync() => syncNow().catchError((Object _) {});

  /// Abgleich und auf das Ende warten; wirft Fehler weiter.
  Future<void> syncNow() async {
    if (_sync == null) return;
    if (_running != null) {
      _again = true;
      return _running;
    }
    final run = _run();
    _running = run;
    try {
      await run;
    } finally {
      _running = null;
      if (_again) {
        _again = false;
        unawaited(sync());
      }
    }
  }

  Future<void> _run() async {
    final sync = _sync!;
    status.value = status.value.copyWith(syncing: true);
    try {
      await _ensureSpaces(sync);
      await sync.syncAll();
      if (await _mergeOwnProfiles()) await sync.syncAll();
      await _saveAccount(); // gemerkte Identitäten (TOFU)
      final now = DateTime.now();
      await _settings.set(SettingKeys.hubClock, '${clockOf(db).last}');
      await _settings.set(SettingKeys.hubLastSync, '${now.millisecondsSinceEpoch}');
      status.value = status.value.copyWith(
        syncing: false,
        lastSync: now,
        error: null,
      );
    } on IdentityChangedException catch (e) {
      status.value = status.value.copyWith(syncing: false, identityChanged: e.userId);
      rethrow;
    } catch (e) {
      status.value = status.value.copyWith(syncing: false, error: '$e');
      rethrow;
    }
  }

  /// Eigene Spaces anlegen und die Liste aller Spaces lokal merken.
  Future<void> _ensureSpaces(HubSync sync) async {
    if (!_spacesReady) {
      await sync.ensureSpace(kind: 'personal');
      await sync.ensureSpace(kind: 'personal', app: 'hub');
      for (final f in await _api!.families()) {
        await sync.ensureSpace(kind: 'family', familyId: f['family_id'] as String);
      }
      _spacesReady = true;
    }
    for (final s in await _api!.spaces()) {
      await db.into(db.hubSpaces).insert(
        HubSpacesCompanion.insert(
          spaceId: s['space_id'] as String,
          app: s['app'] as String,
          kind: s['kind'] as String,
          familyId: Value(s['family_id'] as String?),
        ),
        onConflict: DoUpdate(
          (_) => HubSpacesCompanion(
            app: Value(s['app'] as String),
            kind: Value(s['kind'] as String),
            familyId: Value(s['family_id'] as String?),
          ),
        ),
      );
    }
  }

  /// Zwei Profile desselben Kontos (eigenes lokales + schon auf dem Server
  /// vorhandenes aus einer anderen Mai-App) zusammenführen.
  Future<bool> _mergeOwnProfiles() async {
    final uid = _account!.userId;
    final own = (await profiles.all()).where((p) => p.userId == uid).toList();
    if (own.length < 2) return false;
    // Behalten: das zuerst vom Server bekannte (fremder hub_node), sonst das älteste.
    own.sort((a, b) {
      final ra = a.hubNode.isEmpty ? 1 : 0, rb = b.hubNode.isEmpty ? 1 : 0;
      if (ra != rb) return ra - rb;
      return a.createdAt.compareTo(b.createdAt);
    });
    final keep = own.first;
    for (final p in own.skip(1)) {
      await profiles.mergeInto(p.id, keep.id);
    }
    return true;
  }

  // --- KI (§ 11) ---

  /// Ist KI für diese App über den Familienserver nutzbar?
  Future<bool> aiAvailable() async {
    final api = _api;
    if (api == null) return false;
    try {
      final info = await api.aiInfo();
      return info['enabled'] == true && info['allowed'] == true;
    } catch (_) {
      return false;
    }
  }

  /// Strukturierte Anfrage an das Familienmodell.
  Future<Map<String, dynamic>> aiJson(
    String system,
    Map<String, dynamic> input,
    Map<String, dynamic> schema,
  ) async {
    final out = await _api!.aiChat(
      [
        {'role': 'system', 'content': system},
        {'role': 'user', 'content': jsonEncode(input)},
      ],
      format: schema,
      temperature: 0.7,
    );
    return (jsonDecode(out) as Map).cast<String, dynamic>();
  }

  void dispose() {
    stop();
    status.dispose();
  }
}
