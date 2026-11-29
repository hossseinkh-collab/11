# Live Dubbing

Windows desktop application prototype for lawful internet-TV playback and Persian live dubbing.

## Latest release snapshot
- Version: **v0.55.10**
- Archive: [full source ZIP](https://github.com/hossseinkh-collab/11/releases) (placeholder; archive stored in ChatGPT Library pending binary GitHub upload)
- SHA-256: `c0fa4138b0aa111d0dc1378682eb3f7f4a899bfb0b585fd85d693836b2607e57`
- Tests: **306 passed, 2 skipped**
- `compileall`: passed; ZIP integrity: passed (80 files, cache excluded)

## Progress estimate: 48%
Milestone-weighted estimate, not code coverage:
| Area | Complete |
|---|---:|
| IPTV catalog & playback foundation | 75% |
| Dubbing pipeline | 65% |
| Timeline / mixer / PCM | 46% |
| Unified Qt audio/video | 12% |
| Recovery, UI & settings | 50% |
| Windows packaging & QA | 20% |

## v0.55.10
Added an opt-in `PCMPlaybackCoordinator` that assembles timestamped mixer, bounded FIFO, Qt output adapter, capture PCM callback attachment and pipeline dub sink into one lifecycle owner. It supports start rollback, session reset, stop/detach and injected output factories for deterministic tests. It is not automatically wired into the main UI/media session or verified against an actual Qt device; video audio must be muted while the PCM path owns audio.

## v0.55.9
Capture PCM resampler detects PTS discontinuities and resets interpolation phase at new epochs; non-finite PTS is rejected. Original source PTS remains preserved.

## Validation limits
PySide6 unavailable locally, so 2 GUI tests skip. No verified Windows build/installer, actual device playback, live IPTV, or real Whisper/Piper/Gemini test is claimed.

## GitHub source status
This repository still contains release metadata, not the complete application source. The full v0.55.10 archive is stored in ChatGPT Library; full source transfer to GitHub remains outstanding.

Use only lawful streams; no DRM, authentication, or geoblock bypass.
