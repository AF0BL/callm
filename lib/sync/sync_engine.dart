import 'package:callm/providers/sync_provider.dart';

import '../model/log_entry.dart';
import '../sync/tip_store.dart';

class SyncEngine {
  final TipStore _tipStore;
  final SyncStateNotifier _notifier;

  SyncEngine({required TipStore tipStore, required SyncStateNotifier stateNotifier})
    : _tipStore = tipStore, _notifier = stateNotifier;

  Future<void> subscribeCalendar(String calendarId) async {
    _notifier.subscribeCalendar(calendarId);
  }

  Future<void> receiveLogEntry(String calendarId, LogEntry entry) async {
    _tipStore.append(calendarId, entry);
    _notifier.updateTips({calendarId: entry.id});
    _notifier.addPendingNotification(calendarId);
  }
}

