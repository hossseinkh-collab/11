# Live Dubbing

Windows desktop application prototype for lawful internet-TV playback and Persian live dubbing.

## Latest release snapshot
- Version: **v0.55.33**
- Package: `live_dubbing_app_v0_55_33.zip` (80 files; ZIP integrity verified)
- SHA-256: `b6c8414fd3f928687f46a6ca4608a91f2a11feeffa3b569e526989eb9cfc85b6`
- Tests: **346 passed, 2 skipped, 89 subtests**
- `compileall`: passed
- Change: Timed mixer exposes pending queue duration and cumulative discarded mono frames, allowing more informative backlog diagnostics.

## Progress estimate: 49%
Milestone-weighted estimate (not code coverage):
| Area | Complete |
|---|---:|
| IPTV catalog & playback foundation | 75% |
| Dubbing pipeline | 65% |
| Timeline / mixer / PCM | 46% |
| Unified Qt audio/video | 12% |
| Recovery, UI & settings | 50% |
| Windows packaging & QA | 20% |

## v0.55.33
Realtime timed mixer reports `queued_seconds` and cumulative `dropped_frames`. Exact discarded-frame telemetry covers both queue-limit eviction and oversized-chunk trimming; it remains cumulative across normal queue rendering and reset operations.

## Validation limits
PySide6 unavailable locally, so 2 GUI tests skip. No verified Windows build/installer, real device playback, live IPTV, or real Whisper/Piper/Gemini test is claimed.

## GitHub source status
Repository currently holds release metadata, not the full application source. Complete source upload remains pending.

Use only lawful streams; no DRM, authentication, or geoblock bypass.
