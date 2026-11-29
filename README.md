# Live Dubbing

Windows desktop application prototype for lawful internet-TV playback and Persian live dubbing.

## Latest release snapshot
- Version: **v0.55.29**
- Package: live_dubbing_app_v0_55_29.zip (verified locally; 80 files)
- SHA-256: `e700e6bcd4df8930ada62658f6516ee1093fbc1c6f99afdbe277c3bf10f5d628`
- Tests: **338 passed, 2 skipped, 79 subtests**
- `compileall`: passed; ZIP integrity: passed
- Fix: failed PCM output startup now best-effort stops partially initialized output, invalidates capture, resets mixer/FIFO, and allows a retry.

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

## v0.55.29
PCM output startup rollback cleans up partially initialized device adapters and safely re-arms the capture bridge on retry. Regression test covers failed initialization, cleanup, and retry. Validation: 338 passed, 2 skipped, 79 subtests; compileall passed; ZIP integrity verified.

## Validation limits
PySide6 unavailable locally, so 2 GUI tests skip. No verified Windows build/installer, real device playback, live IPTV, or real Whisper/Piper/Gemini test is claimed.

## GitHub source status
Repository currently holds release metadata, not the full application source. Complete source upload remains pending.

Use only lawful streams; no DRM, authentication, or geoblock bypass.
