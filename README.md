# Live Dubbing

Windows desktop application prototype for lawful internet-TV playback and Persian live dubbing.

## Latest release snapshot
- Version: **v0.55.36**
- Package: `live_dubbing_app_v0_55_36.zip` (80 files; ZIP integrity verified)
- SHA-256: `1be21b4eb9827d4c5b09f644b609a8ccacb27e501cc319244307c3164fad4aed`
- Tests: **351 passed, 2 skipped, 89 subtests**
- `compileall`: passed
- Change: Dedicated PCM audio-capture PTS clock calibrated from capture arrival, correcting chunk read latency; monotonic dub target maps back into audio capture PTS. Video packet monitor remains optional diagnostics.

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

## v0.55.36
PCM absolute target scheduling now uses an independent capture-audio clock, not video packet timestamps. Each audio capture chunk calibrates its PTS against monotonic time using chunk duration to estimate chunk-start time. The inverse mapping sends a future monotonic target back into the source PTS domain used by the mixer. The FFprobe video monitor is optional and its packet arrival times do not represent rendered presentation. Capture observer callback supports duration while preserving two-argument callbacks.

## Validation limits
PySide6 unavailable locally, so 2 GUI tests skip. No verified Windows build/installer, real device playback, live IPTV, or real Whisper/Piper/Gemini test is claimed.

## GitHub source status
Repository currently holds release metadata, not the full application source. Complete source upload remains pending.

Use only lawful streams; no DRM, authentication, or geoblock bypass
