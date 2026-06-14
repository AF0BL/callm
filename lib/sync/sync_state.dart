import '../model/calendar.dart';

class SyncState {
  final Set<CalendarId> subscribedCalendars;
  final Map<CalendarId, CalendarTip> currentTips;
  final List<CalendarTip> pendingNotifications;
  final List<CalendarTip> pendingUploads;

  const SyncState({
    this.subscribedCalendars = const {},
    this.currentTips = const {},
    this.pendingNotifications = const [],
    this.pendingUploads = const [],
  });

  SyncState copyWith({
    Set<CalendarId>? subscribedCalendars,
    Map<CalendarId, CalendarTip>? currentTips,
    List<CalendarTip>? pendingNotifications,
    List<CalendarTip>? pendingUploads,
  }) {
    return SyncState(
      subscribedCalendars: subscribedCalendars ?? this.subscribedCalendars,
      currentTips: currentTips ?? this.currentTips,
      pendingNotifications: pendingNotifications ?? this.pendingNotifications,
      pendingUploads: pendingUploads ?? this.pendingUploads,
    );
  }
}
