import '../providers/sync_provider.dart';
import '../model/log_entry.dart';
import '../model/calendar.dart';
import '../sync/tip_store.dart';

class SyncEngine {
  final TipStore _tipStore;
  final SyncStateNotifier _notifier;

  SyncEngine({
    required TipStore tipStore,
    required SyncStateNotifier stateNotifier,
  }) : _tipStore = tipStore,
       _notifier = stateNotifier;

  Future<void> subscribeCalendar(CalendarId calendarId) async {
    _notifier.subscribeCalendar(calendarId);
  }

  Future<void> receiveLogEntry(CalendarId calendarId, LogEntry entry) async {
    _tipStore.append(calendarId, entry);
    final CalendarTip tip = CalendarTip(
      contentHash: entry.contentHash,
      timestamp: entry.createdAt,
    );
    _notifier.updateTips({calendarId: tip});
    _notifier.addPendingNotification(tip);
  }
}
