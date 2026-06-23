import 'device_id.dart';
import 'package:uuid/uuid.dart';

class Calendar {
  final CalendarId id;
  final DeviceId ownerId;

  const Calendar({required this.id, required this.ownerId});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Calendar && other.id == id && other.ownerId == ownerId);

  @override
  int get hashCode => Object.hash(id, ownerId);

  @override
  String toString() => 'Calendar($id, owner: $ownerId)';
}

class CalendarId {
  final String value;
  static const _uuid = Uuid();
  CalendarId([String? v]) : value = v ?? _uuid.v4();

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CalendarId &&
          runtimeType == other.runtimeType &&
          value == other.value;

  @override
  int get hashCode => value.hashCode;
}

// Metadata uniquely describing a single content update, typically the most recent
class CalendarTip {
  final String contentHash;
  final DateTime timestamp;

  const CalendarTip({required this.contentHash, required this.timestamp});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CalendarTip &&
          runtimeType == other.runtimeType &&
          other.contentHash == contentHash &&
          other.timestamp == timestamp;

  @override
  int get hashCode => Object.hash(contentHash, timestamp);
}
