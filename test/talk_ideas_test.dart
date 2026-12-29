import 'package:flutter_test/flutter_test.dart';
import 'package:mai_stay_in_touch/domain/importance.dart';
import 'package:mai_stay_in_touch/domain/talk_ideas.dart';

void main() {
  test('Anfrage enthält weder Name noch Nummer, nur das Nötigste', () {
    final r = TalkIdeas.request(
      now: DateTime(2026, 12, 20),
      language: 'de',
      lastContact: DateTime(2026, 12, 6),
      importance: Importance.often,
      note: '  Hat einen neuen Job  ',
    );
    expect(r, {
      'language': 'de',
      'month': 12,
      'days_since_last_contact': 14,
      'how_often': 'often',
      'my_note': 'Hat einen neuen Job',
      'count': 3,
    });
    expect(
      TalkIdeas.request(now: DateTime(2026), language: 'en').containsKey('my_note'),
      isFalse,
    );
  });

  test('Antwort wird geprüft, gekürzt und begrenzt', () {
    expect(TalkIdeas.parse(null), isEmpty);
    expect(TalkIdeas.parse({'ideas': 'kein Array'}), isEmpty);
    expect(TalkIdeas.parse({
      'ideas': ['  Frag nach dem Urlaub ', '', 3, 'x' * 500, 'a', 'b', 'c', 'd'],
    }), [
      'Frag nach dem Urlaub',
      '${'x' * (TalkIdeas.maxLength - 1)}…',
      'a',
      'b',
      'c',
    ]);
  });
}
