# Live Dubbing

Windows desktop application prototype for lawful internet-TV playback and Persian live dubbing.

## Latest release snapshot
- Version: **v0.55.6**
- Archive: [full source ZIP](https://github.com/hossseinkh-collab/11/releases) (placeholder; archive stored in ChatGPT Library pending binary GitHub upload)
- SHA-256: `077117ff256be3ad798a985962ae2ed3549233aa3fc24b8b3e03b74e07a576a8`
- Tests: **298 passed, 2 skipped, 76 subtests passed**
- `compileall`: passed; ZIP integrity: passed (78 files, cache excluded)

## Progress estimate: 48%
Milestone-weighted estimate, not code coverage:
| Area | Complete |
|---|---:|
| IPTV catalog & playback foundation | 75% |
| Dubbing pipeline | 65% |
| Timeline / mixer / PCM | 40% |
| Unified Qt audio/video | 10% |
| Recovery, UI & settings | 50% |
| Windows packaging & QA | 20% |

## v0.55.6
Introduced a device-independent `PCMPlaybackBridge`: timestamped original PCM is mixed with queued dub overlays, then submitted to a bounded FIFO for a device adapter. Session reset clears pending overlays and mixer state; counters expose submitted/buffered/dropped/underrun frames. It is not yet wired to live FFmpeg/QMediaPlayer callbacks, nor does it establish an A/V clock.

## Known validation limits
PySide6 unavailable locally (DNS/network limitation), so 2 GUI tests skip. No verified Windows build/installer, actual device playback, live IPTV, or real Whisper/Piper/Gemini test is claimed.

## GitHub source status
This repository still contains release metadata, not the complete application source. The full v0.55.6 archive is stored in ChatGPT Library; full source transfer to GitHub remains outstanding.

Use only lawful streams; no DRM, authentication, or geoblock bypass.
