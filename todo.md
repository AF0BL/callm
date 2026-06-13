## 1. Project Setup & Tooling
- [x] Initialize flat, behavior-based layout (`lib/model`, `lib/sync`, `lib/camera`, `lib/media`, `lib/providers`, `lib/ui`)
- [x] Configure `pubspec.yaml` with approved dependencies (`flutter_riverpod`, `http`, `image_picker`, `mobile_scanner`, `image`, `flutter_local_notifications`, `path_provider`, `workmanager`)
- [x] Set up Vim LSP (`dartls`), formatting, and terminal workflow
- [x] Add `.editorconfig` and `analysis_options.yaml` for consistent style

## 2. Core Data Models & Immutability
- [x] Create `CalendarId` and `CalendarTip` as first-class types (even if just String aliases initially)
- [ ] Define immutable `SyncState` model with first-class datatypes: `Set<CalendarId>`, `Map<CalendarId, CalendarTip>`, `List<CalendarTip>`
- [ ] Implement `LogEntry` with ordering/deduplication field (`"20260522T140000Z-33cbc522"`)
- [ ] Test immutability & `copyWith` behavior for all models

## 3. State Management & Sync Engine (Riverpod 3.0)
 Add @visibleForTesting annotations to internal sync helpers to improve test readability without exposing implementation details.
- [ ] Expose state via `StateNotifierProvider<SyncEngine, SyncState>`
- [ ] Create `SyncEngine` class wrapping `TipStore`, P2P client/server stubs, and backoff logic
- [x] Test `subscribeCalendar` accumulates subscriptions without clobbering
- [ ] Test full state transition: subscribe → receive tip → update state → trigger notification flag. Assert immutability of snapshots.

## 4. Persistence Layer
- [ ] Make sure data storage survives app exiting (local file/DB integration test)
- [ ] Test `TipStore` append-only behavior and tip comparison logic
- [ ] Verify sync state serialization/deserialization matches persisted format

## 5. Media & Camera Processing
- [ ] Wire `image_picker`/`mobile_scanner`) for QR scan + photo capture
- [ ] Implement async image processing: full-res stored locally, <1MB sync version generated immediately after capture
- [ ] Test async image processing: mock capture → resize → verify small file <1MB, full-res preserved, default sync flag set to `small`. Toggle test verifies flag change without regenerating files.
- [ ] Default to syncing small version; add UI toggle for full-res sync

## 6. UI, Routing & Deep Links
- [ ] Configure `AndroidManifest.xml` for `callm://` deep-link `<intent-filter>`
- [ ] Implement router with views: overview, settings, create calendar, view calendar, create comment, view comment
- [ ] Test deep-link payload parsing discards inputs with malformed strings and falls back to overview
- [ ] Handle deep-link routing to "view comment" screen based on notification payload
- [ ] Test deep-link routing: verify `callm://calendar/{id}` resolves correctly; Verify back-stack behavior (no dead ends/leaks)

## 7. P2P Discovery & HTTP Sync Protocol
- [ ] Mock HTTP server in tests; verify /logs returns empty list when no entries exist after given tip.
- [ ] Mock mDNS broadcast; verify peer list populates on same subnet, excludes offline peers.
- [ ] Each app instance hosts a dynamic-port HTTP server (advertised via mDNS)
- [ ] Test `/logs` endpoint request/response parsing for valid/invalid `after_tip`, empty payload, malformed JSON. Verify latest-first, batched transfer logic.
- [ ] Implement mDNS peer discovery on local network
- [ ] Handle connection state, timeouts, and graceful shutdown

## 8. Background & Scheduling (WorkManager)
- [ ] Configure `workmanager` for periodic sync tasks that survive app backgrounding
- [ ] ‼️ Implement quadratic falloff backoff: ≤5 min tip age → every 10s; >5 min & <1hr → ~12m; ≥1hr → 60m
- [ ] Ensure notifications trigger correctly from background sync tasks

## Future Work
- [ ] Migrate `DeviceId` → `User` (local display name mapping)
- [ ] QR code includes human readable user and calendar names
- [ ] Rename `Calendar` → `Project`; add `Comment`, `Progress`, `Report` log subtypes
- [ ] Implement WebRTC for cross-NAT/cross-network sync
- [ ] Add photo crop/center UI feature
- [ ] Optimize memory/CPU during resize (move to `Isolate`)
- [ ] Add user-configurable sync toggle per calendar
