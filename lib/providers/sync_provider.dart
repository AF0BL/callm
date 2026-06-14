import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../sync/sync_state.dart';
import '../model/calendar.dart';

class SyncStateNotifier extends Notifier<SyncState> {
  @override
  SyncState build() => const SyncState();

  void subscribeCalendar(CalendarId id) {
    state = state.copyWith(
      subscribedCalendars: {...state.subscribedCalendars, id},
    );
  }

  void updateTips(Map<CalendarId, CalendarTip> tips) {
    state = state.copyWith(currentTips: {...state.currentTips, ...tips});
  }

  void addPendingNotification(CalendarTip tip) {
    state = state.copyWith(
      pendingNotifications: [...state.pendingNotifications, tip],
    );
  }
}

final syncStateProvider = NotifierProvider<SyncStateNotifier, SyncState>(
  SyncStateNotifier.new,
);
