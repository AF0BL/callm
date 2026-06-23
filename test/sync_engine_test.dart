import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../lib/model/log_entry.dart';
import '../lib/sync/sync_engine.dart';
import '../lib/sync/sync_state.dart';
import '../lib/providers/sync_provider.dart';
import '../lib/providers/tip_provider.dart';
import '../lib/model/calendar.dart';
import 'package:test/test.dart';

void main() {
  group('SyncState', () {
    test('is immutable and tracks subscribed calendars', () {
      final state = SyncState(subscribedCalendars: {CalendarId('cal-1')});
      expect(state.subscribedCalendars, contains(CalendarId('cal-1')));

      // Verify immutability (reassigning should not mutate original)
      final tip = CalendarTip(
        contentHash: 'entry-001',
        timestamp: DateTime.utc(2026),
      );
      final updated = state.copyWith(pendingUploads: [tip]);
      expect(updated.pendingUploads, contains(tip));
      expect(state.pendingUploads, isEmpty);
    });
  });

  group('SyncEngine', () {
    late SyncEngine engine;
    late ProviderContainer container;

    setUp(() {
      container = ProviderContainer.test();
      engine = SyncEngine(
        tipStore: container.read(tipStoreProvider),
        stateNotifier: container.read(syncStateProvider.notifier),
      );
    });
    test('subscribing to a calendar updates state', () async {
      final calId = CalendarId('cal-2');
      final initialState = container.read(syncStateProvider);
      expect(initialState.subscribedCalendars, isEmpty);
      container.read(syncStateProvider.notifier).subscribeCalendar(calId);
      final newState = container.read(syncStateProvider);
      expect(newState.subscribedCalendars, contains(calId));
    });

    test(
      'receiving a tip updates state and triggers notification flag',
      () async {
        final calId = CalendarId('cal-3');
        final calTip = CalendarTip(
          contentHash: 'abc123',
          timestamp: DateTime.utc(2025),
        );
        final entry = LogEntry(
          id: 'tip-x',
          calendarId: calId,
          data: {},
          createdAt: DateTime.utc(2025),
        );

        engine.receiveLogEntry(calId, entry);
        final state = container.read(syncStateProvider);

        expect(state.currentTips[calId], equals('tip-x'));
        expect(state.pendingNotifications.contains(calTip), isTrue);
      },
    );

    test(
      'subscribeCalendar accumulates subscriptions without clobbering',
      () async {
        final notifier = container.read(syncStateProvider.notifier);
        final calA = CalendarId("cal-A");
        final calB = CalendarId("cal-B");
        notifier.subscribeCalendar(calA);
        expect(
          container.read(syncStateProvider).subscribedCalendars,
          contains(calA),
        );

        notifier.subscribeCalendar(calB);
        final state = container.read(syncStateProvider);
        expect(state.subscribedCalendars, hasLength(2));
        expect(state.subscribedCalendars, containsAll([calA, calB]));
      },
    );
  });
}
