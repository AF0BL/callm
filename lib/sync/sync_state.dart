// Is this now entirely unused after migrating riverpod 2 to 3?
class SyncState {
  final Set<String> subscribedCalendars;
  final Map<String, String> currentTips;
  final List<String> pendingNotifications;
  final List<String> pendingUploads;

  const SyncState({
    this.subscribedCalendars = const {},
    this.currentTips = const {},
    this.pendingNotifications = const [],
    this.pendingUploads = const [],
  });

  SyncState copyWith({
    Set<String>? subscribedCalendars,
    Map<String, String>? currentTips,
    List<String>? pendingNotifications,
    List<String>? pendingUploads,
  }) {
    return SyncState(
      subscribedCalendars: subscribedCalendars ?? this.subscribedCalendars,
      currentTips: currentTips ?? this.currentTips,
      pendingNotifications: pendingNotifications ?? this.pendingNotifications,
      pendingUploads: pendingUploads ?? this.pendingUploads,
    );
  }
}

