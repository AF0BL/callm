import 'package:test/test.dart';
import '../lib/model/calendar.dart';

void main() {
  group('CalendarTip', () {
    test('stores hash and timestamp, equal by value', () {
      final tip1 = CalendarTip(
        contentHash: 'abc123',
        timestamp: DateTime.utc(2025),
      );
      final tip2 = CalendarTip(
        contentHash: 'abc123',
        timestamp: DateTime.utc(2025),
      );
      expect(tip1, equals(tip2));
      expect(tip1.hashCode, equals(tip2.hashCode));

      final tip3 = CalendarTip(
        contentHash: 'deffff',
        timestamp: DateTime.utc(2025),
      );
      expect(tip1, isNot(equals(tip3)));
      expect(tip1.hashCode, isNot(equals(tip3.hashCode)));
    });
  });
}
