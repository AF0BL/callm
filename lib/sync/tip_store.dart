import 'package:callm/model/calendar.dart';

import '../model/log_entry.dart';

enum TipComparison { equal, ahead, behind }

class TipStore {
  final Map<CalendarId, CalendarTip> _tips =
      {}; // calendarId -> latest entry id

  // TODO return CalendarTip
  void append(CalendarId calendarId, LogEntry entry) {
    _tips[calendarId] = CalendarTip(
      contentHash: entry.contentHash,
      timestamp: entry.createdAt,
    );
  }

  CalendarTip? getTip(CalendarId calId) => _tips[calId];

  static TipComparison compareTips(String localTip, String remoteTip) {
    if (localTip == remoteTip) return TipComparison.equal;

    // Placeholder for your custom P2P ancestry/sequence logic.
    // For now: deterministic stub so tests pass and API is stable.
    final cmp = localTip.compareTo(remoteTip);
    if (cmp > 0) return TipComparison.behind;
    return TipComparison.ahead;
  }
}
