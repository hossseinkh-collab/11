# Live Dubbing

Windows desktop application prototype for lawful internet-TV playback and Persian live dubbing.

## Latest release snapshot
- Version: **v0.55.37**
- Package: `live_dubbing_app_v0_55_37.zip` (80 files; ZIP integrity verified)
- SHA-256: `cc87ebdf7b336f089cb678b79dfcefd503cf5887f69e2169eb8c549d708e8860`
- Tests: **353 passed, 2 skipped, 89 subtests**
- `compileall`: passed
- Change: Uncalibrated capture clock is now recoverable; absolute PCM scheduling raises a typed condition before enqueue and the pipeline falls back to segment source PTS rather than failing.

## Progress estimate: 49%
Milestone-weighted estimate (not code coverage):
| Area | Complete |
|---|---:|
| IPTV catalog & playback foundation | 75% |
| Dubbing pipeline | 65% |
| Timeline / mixer / PCM | 49% |
| Unified Qt audio/video | 12% |
| Recovery, UI & settings | 50% |
| Windows packaging & QA | 20% |

## v0.55.37
Absolute PCM scheduling now treats missing clock calibration as a recoverable condition. The timestamped sink raises a typed `ClockMappingUnavailable` before enqueuing speech; pipeline falls back to segment source PTS so the first speech result cannot fail the dubbing worker while the capture clock is warming up. Regression tests cover both no-partial-enqueue and fallback playback.

## Validation limits
PySide6 unavailable locally, so 2 GUI tests skip. No verified Windows build/installer, real device playback, live IPTV, or real Whisper/Piper/Gemini test is claimed.

## GitHub source status
Repository currently holds release metadata, not the full application source. Complete source upload remains pending.

Use only lawful streams; no DRM, authentication, or geoblock bypass
