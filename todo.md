# callm - Implementation Checklist

## Project Setup & Tooling
- [ ] Initialize flat, behavior-based layout (`lib/model`, `lib/sync`, `lib/camera`, `lib/media`, `lib/providers`, `lib/ui`)
- [x] Configure `pubspec.yaml` with approved dependencies (`flutter_riverpod`, `http`, `image_picker`, `mobile_scanner`, `image`, `flutter_local_notifications`, `path_provider`, `workmanager`)
- [x] Set up Vim LSP (`dartls`), formatting, and terminal workflow
- [ ] Add `.editorconfig` and `analysis_options.yaml` for consistent style

## Clean up scaffolding
- [ ] LogEntry should expose an ordering/deduplication field like "20260522T140000Z-33cbc522"
- [x] SyncEngine.subscribeCalendar should not clobber existing subscriptions
- [ ] Calendar.id should get a first class datatype, even if it's just an alias to String
- [ ] SyncState should likewise contain first class datatypes, probably Set<CalendarId> subscribedCalendars; Map<CalendarId, CalendarTip> currentTips; List<CalendarTip> pendingNotifications; List<CalendarTip> pendingUploads.


## Core Features & Testing
### State Management
- [ ] Test `SyncEngine` state transitions: subscribe calendar → receive tip → update state → trigger notification provider. Assert immutability of snapshots.
- [ ] Define immutable `SyncState` model (current tips, subscribed calendars, pending uploads, connection status)
- [ ] Create `SyncEngine` class wrapping `TipStore`, P2P client/server, and backoff logic
- [ ] Expose via `StateNotifierProvider<SyncEngine, SyncState>`
- [ ] Make sure data storage survives app exiting

### UI, Routing & Deep Links
- [ ] Test deep-link routing: verify `callm://calendar/{id}` resolves to "view comment" route; invalid payloads fallback to overview. Verify back-stack behavior (no dead ends/leaks).
- [ ] Implement router with views: overview, settings, create calendar, view calendar, create comment, view comment
- [ ] Configure `AndroidManifest.xml` for `callm://` deep-link `<intent-filter>`
- [ ] Handle deep-link routing to "view comment" screen based on notification payload

### Media & Camera
- [ ] Test async image processing: mock capture → resize → verify small file <1MB, full-res preserved, default sync flag set to `small`. Toggle test verifies flag change without regenerating files.
- [ ] Wire `image_picker`/`mobile_scanner`) for QR scan + photo capture
- [ ] Implement async image processing: full-res stored locally, <1MB sync version generated immediately after capture
- [ ] Default to syncing small version; add UI toggle for full-res sync

### Testing (P2P & Integration)
- [ ] Test `/logs` endpoint request/response parsing for valid/invalid `after_tip`, empty payload, malformed JSON. Verify latest-first, batched transfer logic.
- [ ] Mock mDNS broadcast; verify peer list populates on same subnet, excludes offline peers.

## P2P Discovery & HTTP Sync (mDNS + HTTP)
- [ ] Implement mDNS peer discovery on local network
- [ ] Each app instance hosts a dynamic-port HTTP server (advertised via mDNS)
- [ ] Design `/logs` endpoint: accepts `POST { after_tip: "..." }`, returns logs chronologically after tip
- [ ] Handle connection state, timeouts, and graceful shutdown

## Background & Scheduling (WorkManager)
- [ ] Configure `workmanager` for periodic sync tasks that survive app backgrounding
- [ ] ‼️ Implement quadratic falloff backoff:
  - ≤5 min tip age → every 10s
  - >5 min & <1hr → ~12m
  - ≥1hr → 60m
- [ ] Ensure notifications trigger correctly from background sync tasks

## Future Work
- [ ] Migrate `DeviceId` → `User` (local display name mapping)
- [ ] QR code includes human readable user and calendar names
- [ ] Rename `Calendar` → `Project`; add `Comment`, `Progress`, `Report` log subtypes
- [ ] Implement WebRTC for cross-NAT/cross-network sync
- [ ] Add photo crop/center UI feature
- [ ] Optimize memory/CPU during resize (move to `Isolate`)
- [ ] Add user-configurable sync toggle per calendar
