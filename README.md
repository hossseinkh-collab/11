# Live Dubbing

Windows desktop application prototype for lawful internet-TV playback and Persian live dubbing.

## Latest release snapshot
- Version: **v0.55.30**
- Package: `live_dubbing_app_v0_55_30.zip` (80 files; ZIP integrity verified)
- SHA-256: `98702550b99842bfa60017448a1a23d9f719f5de2131832cc32b77e7a0bf7f94`
- Tests: **341 passed, 2 skipped, 84 subtests**
- `compileall`: passed
- Change: Timestamped dub PCM queue now has a total duration cap (60 seconds default) as well as segment count cap. Oversized clips retain the newest tail with source PTS adjusted; queue pressure discards oldest chunks to bound memory.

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

## v0.55.30
Timed dubbed-PCM queue enforces a 60-second default memory cap (configurable) plus chunk-count cap. Oversized individual chunks are tail-trimmed with PTS adjustment; under pressure oldest segments are discarded. Regression tests cover limits, ordering and timestamp correctness.

## Validation limits
PySide6 unavailable locally, so 2 GUI tests skip. No verified Windows build/installer, real device playback, live IPTV, or real Whisper/Piper/Gemini test is claimed.

## GitHub source status
Repository currently holds release metadata, not the full application source. Complete source upload remains pending.

Use only lawful streams; no DRM, authentication, or geoblock bypass.
