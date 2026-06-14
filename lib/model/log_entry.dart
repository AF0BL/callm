import '../model/calendar.dart';

class LogEntry {
  final String id;
  final CalendarId calendarId;
  final Map<String, dynamic> data;
  final DateTime createdAt;

  const LogEntry({
    required this.id,
    required this.calendarId,
    required this.data,
    required this.createdAt,
  });
  String get contentHash {
    // TODO: sha256 or similar of data
    return "abc123";
  }
}
