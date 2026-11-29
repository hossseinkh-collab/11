# Live Dubbing

Windows desktop application prototype for lawful internet-TV playback and Persian live dubbing.

## Latest release snapshot
- Version: **v0.55.31**
- Package: `live_dubbing_app_v0_55_31.zip` (80 files; ZIP integrity verified)
- SHA-256: `c49a3b8e42448ed010fe86e49b31586b64870d90f22e01aafba45cba412f2535`
- Tests: **342 passed, 2 skipped, 84 subtests**
- `compileall`: passed
- Change: Timed dub buffer now trims consumed prefixes of partially rendered chunks, so queued-frame count and memory track only pending audio while source PTS remain exact.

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

## v0.55.31
Timed dub buffer trims already-rendered prefixes from partially consumed chunks; remaining audio keeps exact source PTS and queue accounting is reduced accordingly. Regression test verifies split rendering and queued-frame counts.

## Validation limits
PySide6 unavailable locally, so 2 GUI tests skip. No verified Windows build/installer, real device playback, live IPTV, or real Whisper/Piper/Gemini test is claimed.

## GitHub source status
Repository currently holds release metadata, not the full application source. Complete source upload remains pending.

Use only lawful streams; no DRM, authentication, or geoblock bypass.
