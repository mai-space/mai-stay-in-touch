import 'package:mai_hub_client/mai_hub_client.dart' show Hlc;

import '../data/app_database.dart';

/// Hybride Uhr je Datenbank (Protokoll § 10.3). Jede lokale Änderung an
/// einer synchronisierten Tabelle bekommt `hub_hlc = stamp(db)` und
/// `hub_node = ''` (= dieses Gerät, noch nicht vom Server bestätigt).
final _clocks = Expando<Hlc>('hub-clock');

Hlc clockOf(AppDatabase db) => _clocks[db] ??= Hlc();

/// Zeitstempel für eine lokale Änderung.
int stamp(AppDatabase db) => clockOf(db).next();
