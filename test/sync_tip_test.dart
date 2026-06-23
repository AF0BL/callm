import 'package:flutter_test/flutter_test.dart';
import '../lib/model/calendar.dart';
import '../lib/model/device_id.dart';
import '../lib/model/log_entry.dart';
import '../lib/sync/tip_store.dart';

void main() {
  group('LogEntry', () {
    test('constructs LogEntry based on calendarId', () {
      final cal = Calendar(
        id: CalendarId('cal-1'),
        ownerId: DeviceId('owner-a'),
      );
      final entry = LogEntry(
        id: 'entry-001',
        calendarId: cal.id,
        data: {'type': 'report'},
        createdAt: DateTime.utc(2025),
      );

      expect(entry.calendarId, equals(cal.id));
      expect(entry.data['type'], equals('report'));
    });
  });

  group('TipStore', () {
    late TipStore store;

    setUp(() {
      store = TipStore();
    });

    test('appends entry and sets tip to its id', () {
      final cal = Calendar(
        id: CalendarId('cal-1'),
        ownerId: DeviceId('owner-a'),
      );
      final e = LogEntry(
        id: 'e1',
        calendarId: cal.id,
        data: {},
        createdAt: DateTime.utc(2025),
      );

      store.append(cal.id, e);
      expect(store.getTip(cal.id), equals(e.id));
    });

    test('tip updates to latest appended entry id', () {
      final cal = Calendar(
        id: CalendarId('cal-2'),
        ownerId: DeviceId('owner-a'),
      );
      final e1 = LogEntry(
        id: 'e1',
        calendarId: cal.id,
        data: {},
        createdAt: DateTime.utc(2025),
      );
      final e2 = LogEntry(
        id: 'e2',
        calendarId: cal.id,
        data: {},
        createdAt: DateTime.utc(2025).add(Duration(hours: 1)),
      );
      store.append(cal.id, e2);
      expect(store.getTip(cal.id), equals('e2'));

      store.append(cal.id, e1);
      expect(store.getTip(cal.id), equals('e1'));
    });

    test('compareTips returns equal when tips match', () {
      final result = TipStore.compareTips('tip-1', 'tip-1');
      expect(result, equals(TipComparison.equal));
    });

    test('compareTips can return ahead or behind (stubbed for P2P logic)', () {
      // These tests define the API; real ancestry/sequence checks will be wired in later.
      final ahead = TipStore.compareTips('tip-newer', 'tip-older');
      final behind = TipStore.compareTips('tip-older', 'tip-newer');

      expect(ahead, equals(TipComparison.ahead));
      expect(behind, equals(TipComparison.behind));
    });
  });
}
