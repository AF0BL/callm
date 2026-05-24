import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../sync/sync_state.dart';

class SyncStateNotifier extends Notifier<SyncState> {
  @override
  SyncState build() => const SyncState();

  void subscribeCalendar(String id) {
    state = state.copyWith(subscribedCalendars: {...state.subscribedCalendars, id});
  }

  void updateTips(Map<String, String> tips) {
    state = state.copyWith(currentTips: {...state.currentTips, ...tips});
  }

  void addPendingNotification(String calendarId) {
    state = state.copyWith(pendingNotifications: [...state.pendingNotifications, calendarId]);
  }
}

final syncStateProvider = NotifierProvider<SyncStateNotifier, SyncState>(SyncStateNotifier.new);

