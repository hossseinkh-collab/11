# Live Dubbing

Windows desktop application prototype for lawful internet-TV playback and Persian live dubbing.

## Latest release snapshot
- Version: **v0.55.12**
- Archive: [release listing](https://github.com/hossseinkh-collab/11/releases) (binary/source ZIP is currently stored in ChatGPT Library; GitHub upload remains pending)
- SHA-256: `b699c3b7c1e727ae8332a9208b868ec98094459c4b577c12bb5e9ecb50d3aa8e`
- Tests: **317 passed, 2 skipped, 79 subtests**
- `compileall`: passed; ZIP integrity: passed (80 files, cache excluded)

## Progress estimate: 49%
Milestone-weighted estimate, not code coverage:
| Area | Complete |
|---|---:|
| IPTV catalog & playback foundation | 75% |
| Dubbing pipeline | 65% |
| Timeline / mixer / PCM | 46% |
| Unified Qt audio/video | 12% |
| Recovery, UI & settings | 50% |
| Windows packaging & QA | 20% |

## v0.55.12
MediaSession accepts an optional PCMPlaybackCoordinator and owns its lifecycle for dubbing: attach/start before capture, rollback if startup fails, and stop/detach only after capture shutdown succeeds. Capture channel count is derived from the selected FFprobe audio track. Muted video is retained while PCM owns audio. This integration is opt-in, not enabled in the UI by default, and is not hardware-verified.

## v0.55.11
Added an opt-in PCMPlaybackCoordinator assembling timestamped mixer, bounded FIFO, Qt output adapter, capture callback and dub sink, with start rollback, reset and stop/detach lifecycle. Original player audio must be muted when PCM path owns audio.

## Validation limits
PySide6 unavailable locally, so 2 GUI tests skip. No verified Windows build/installer, actual device playback, live IPTV, or real Whisper/Piper/Gemini test is claimed.

## GitHub source status
This repository still contains release metadata, not the complete application source. The archive is stored in ChatGPT Library; full source transfer to GitHub remains outstanding.

Use only lawful streams; no DRM, authentication, or geoblock bypass.
