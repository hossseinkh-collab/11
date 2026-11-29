# Live Dubbing

Windows desktop application prototype for lawful internet-TV playback and Persian live dubbing.

## Latest release snapshot
- Version: **v0.55.32**
- Package: `live_dubbing_app_v0_55_32.zip` (92 files; ZIP integrity verified)
- SHA-256: `f0ac3bf32bab2744f5072128fb0cc5e3c061e66a8b40d02b0e45365c512bf827`
- Tests: **344 passed, 2 skipped, 89 subtests**
- `compileall`: passed
- Change: Integrated realtime timed mixer now exposes queued mono-frame telemetry and allows callers to set the bounded queue-duration limit (default 60 seconds). Tests cover cap enforcement, telemetry, and validation.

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

## v0.55.32
`RealtimeTimedAudioMixer` exposes `queued_frames` and `max_queued_frames` and forwards `max_queued_seconds` to its timed PCM queue, making bounded backlog behavior configurable and observable at the integrated adapter.

## Validation limits
PySide6 unavailable locally, so 2 GUI tests skip. No verified Windows build/installer, real device playback, live IPTV, or real Whisper/Piper/Gemini test is claimed.

## GitHub source status
Repository currently holds release metadata, not the full application source. Complete source upload remains pending.

Use only lawful streams; no DRM, authentication, or geoblock bypass.
