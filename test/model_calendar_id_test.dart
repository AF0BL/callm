// test/model_calendar_id_test.dart
import 'package:test/test.dart';
import '../lib/model/calendar.dart';

void main() {
  group('CalendarId', () {
    test('generates a valid UUID v4 format by default', () {
      final id = CalendarId();
      expect(id.value, matches(RegExp(r'^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$', caseSensitive: false)));
    });

    test('two instances with the same value are equal and share hash code', () {
      const knownId = '550e8400-e29b-41d4-a716-446655440000';
      final id1 = CalendarId(knownId);
      final id2 = CalendarId(knownId);

      expect(id1, equals(id2));
      expect(id1.hashCode, equals(id2.hashCode));
    });

    test('two instances with different values are not equal', () {
      const knownId1 = '550e8400-e29b-41d4-a716-446655440000';
      const knownId2 = '84631c04-cbcd-440f-be58-bc2703f85e7c';

      final id1 = CalendarId(knownId1);
      final id2 = CalendarId(knownId2);

      expect(id1, isNot(equals(id2)));
      expect(id1.hashCode, isNot(equals(id2.hashCode)));
    });
  });
}

