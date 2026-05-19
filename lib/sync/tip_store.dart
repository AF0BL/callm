import '../model/log_entry.dart';

enum TipComparison { equal, ahead, behind }

class TipStore {
  final Map<String, String> _tips = {}; // calendarId -> latest entry id

  void append(String calendarId, LogEntry entry) {
    _tips[calendarId] = entry.id;
  }

  String? getTip(String calendarId) => _tips[calendarId];

  static TipComparison compareTips(String localTip, String remoteTip) {
    if (localTip == remoteTip) return TipComparison.equal;

    // Placeholder for your custom P2P ancestry/sequence logic.
    // For now: deterministic stub so tests pass and API is stable.
    final cmp = localTip.compareTo(remoteTip);
    if (cmp > 0) return TipComparison.behind;
    return TipComparison.ahead;
  }
}

