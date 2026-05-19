class LogEntry {
  final String id;
  final String calendarId;
  final Map<String, dynamic> data;
  final DateTime createdAt;

  const LogEntry({
    required this.id,
    required this.calendarId,
    required this.data,
    required this.createdAt,
  });
}
