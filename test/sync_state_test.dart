import 'dart:math';

import 'package:test/test.dart';
import '../lib/model/calendar.dart';
import '../lib/sync/sync_state.dart';

void main() {
  group('SyncState', () {
    final calId = CalendarId('test-cal-id');
    final tip1 = CalendarTip(
      contentHash: 'abc123',
      timestamp: DateTime.utc(2025),
    );
    final tip2 = CalendarTip(
      contentHash: 'def456',
      timestamp: DateTime.utc(2025),
    );
    test('initializes empty', () {
      final initial = SyncState();

      expect(initial.subscribedCalendars, isEmpty);
      expect(initial.currentTips, isEmpty);
      expect(initial.pendingNotifications, isEmpty);
      expect(initial.pendingUploads, isEmpty);
    });

    final initial = SyncState();
    final updated = initial.copyWith(
      subscribedCalendars: {calId},
      currentTips: {calId: tip1},
      pendingNotifications: [tip1],
      pendingUploads: [tip2],
    );
    test('stores calendar tips', () {
      expect(updated.subscribedCalendars, contains(calId));
      expect(updated.subscribedCalendars, contains(CalendarId('test-cal-id')));
      expect(updated.currentTips[calId], equals(tip1));
      expect(updated.pendingNotifications.first, equals(tip1));
      expect(updated.pendingUploads.first, equals(tip2));
    });
    test('isn\'t clobbered by copyWith', () {
      expect(initial.subscribedCalendars, isEmpty);
    });
  });
}
