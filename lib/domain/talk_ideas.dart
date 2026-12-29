import 'importance.dart';

/// Gesprächsanlässe über die KI des Familienservers (CLIENT-GUIDE § 8).
///
/// Gesendet wird nur das Nötigste: Tage seit dem letzten Kontakt,
/// Wichtigkeit, Monat und die eigene Notiz — nie Name oder Nummer.
abstract final class TalkIdeas {
  static const maxIdeas = 5;
  static const maxLength = 240;

  static const system =
      'Du hilfst jemandem, sich bei Freunden und Familie zu melden. '
      'Schlage kurze, warme, konkrete Gesprächsanlässe oder erste Sätze vor. '
      'Keine Floskeln, keine Ratschläge zur Beziehung, keine erfundenen Fakten '
      'über die Person. Antworte nur mit JSON nach Schema, in der Sprache '
      '"language".';

  static const schema = <String, dynamic>{
    'type': 'object',
    'properties': {
      'ideas': {
        'type': 'array',
        'items': {'type': 'string'},
        'minItems': 1,
        'maxItems': maxIdeas,
      },
    },
    'required': ['ideas'],
  };

  /// Eingabe für das Modell.
  static Map<String, dynamic> request({
    required DateTime now,
    required String language,
    DateTime? lastContact,
    Importance? importance,
    String? note,
  }) {
    final n = note?.trim();
    return {
      'language': language,
      'month': now.month,
      'days_since_last_contact': lastContact == null
          ? null
          : now.difference(lastContact).inDays,
      'how_often': importance?.name,
      if (n != null && n.isNotEmpty) 'my_note': n.length > 500 ? n.substring(0, 500) : n,
      'count': 3,
    };
  }

  /// Antwort prüfen: nur nicht leere Texte, gekürzt, höchstens [maxIdeas].
  /// Unbrauchbare Antworten ergeben eine leere Liste.
  static List<String> parse(Object? json) {
    if (json is! Map) return const [];
    final ideas = json['ideas'];
    if (ideas is! List) return const [];
    final out = <String>[];
    for (final i in ideas) {
      if (i is! String) continue;
      final t = i.trim();
      if (t.isEmpty) continue;
      out.add(t.length > maxLength ? '${t.substring(0, maxLength - 1)}…' : t);
      if (out.length == maxIdeas) break;
    }
    return out;
  }
}
