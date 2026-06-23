import 'package:flutter_test/flutter_test.dart';
import '../lib/model/device_id.dart';
import '../lib/model/calendar.dart';

void main() {
  group('DeviceId', () {
    test('generates unique IDs', () {
      final id1 = DeviceId.generate();
      final id2 = DeviceId.generate();
      expect(id1, isNot(equals(id2)));
    });

    test('equality works correctly', () {
      final base = 'test-device-001';
      final a = DeviceId(base);
      final b = DeviceId(base);
      final c = DeviceId('other');

      expect(a, equals(b));
      expect(a, isNot(equals(c)));
    });
  });

  group('Calendar', () {
    test('identity based on id and ownerId', () {
      final cal1 = Calendar(
        id: CalendarId('cal-1'),
        ownerId: DeviceId('owner-a'),
      );
      final cal1a = Calendar(
        id: CalendarId('cal-1'),
        ownerId: DeviceId('owner-a'),
      );
      final cal3 = Calendar(
        id: CalendarId('cal-2'),
        ownerId: DeviceId('owner-a'),
      );

      expect(cal1, equals(cal1a));
      expect(cal1, isNot(equals(cal3)));
    });
  });
}
