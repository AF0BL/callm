import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import '../lib/model/log_entry.dart';
import '../lib/sync/sync_engine.dart';
import '../lib/sync/sync_state.dart';
import '../lib/providers/sync_provider.dart';
import '../lib/providers/tip_provider.dart';

void main() {
  group('SyncState', () {
    test('is immutable and tracks subscribed calendars', () {
      final state = SyncState(subscribedCalendars: {'cal-1'});
      expect(state.subscribedCalendars, contains('cal-1'));

      // Verify immutability (reassigning should not mutate original)
      final updated = state.copyWith(pendingUploads: ['entry-001']);
      expect(updated.pendingUploads, contains('entry-001'));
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
      final initialState = container.read(syncStateProvider);
      expect(initialState.subscribedCalendars, isEmpty);
      container.read(syncStateProvider.notifier).subscribeCalendar('cal-2');
      final newState = container.read(syncStateProvider);
      expect(newState.subscribedCalendars, contains('cal-2'));
    });

    test('receiving a tip updates state and triggers notification flag', () async {
      final calId = 'cal-3';
      final entry = LogEntry(
        id: 'tip-x', calendarId: calId, data: {}, createdAt: DateTime.utc(2025),
      );

      engine.receiveLogEntry(calId, entry);
      final state = container.read(syncStateProvider);

      expect(state.currentTips[calId], equals('tip-x'));
      expect(state.pendingNotifications.contains(calId), isTrue);
    });

    test('subscribeCalendar accumulates subscriptions without clobbering', () async {
      final notifier = container.read(syncStateProvider.notifier);

      notifier.subscribeCalendar('cal-A');
      expect(container.read(syncStateProvider).subscribedCalendars, contains('cal-A'));

      notifier.subscribeCalendar('cal-B');
      final state = container.read(syncStateProvider);
      expect(state.subscribedCalendars, hasLength(2));
      expect(state.subscribedCalendars, containsAll(['cal-A', 'cal-B']));
    });

  });
}

