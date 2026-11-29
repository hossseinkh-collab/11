# Live Dubbing

Windows desktop application prototype for lawful internet-TV playback and Persian live dubbing.

## Latest release snapshot
- Version: **v0.55.7**
- Archive: [full source ZIP](https://github.com/hossseinkh-collab/11/releases) (placeholder; archive stored in ChatGPT Library pending binary GitHub upload)
- SHA-256: `ad0e733cedf5a55f0e59be492d340a037d9343fe8a5756dee675cc7f17802be0`
- Tests: **302 passed, 2 skipped, 76 subtests passed**
- `compileall`: passed; ZIP integrity: passed (78 files, cache excluded)

## Progress estimate: 48%
Milestone-weighted estimate, not code coverage:
| Area | Complete |
|---|---:|
| IPTV catalog & playback foundation | 75% |
| Dubbing pipeline | 65% |
| Timeline / mixer / PCM | 43% |
| Unified Qt audio/video | 10% |
| Recovery, UI & settings | 50% |
| Windows packaging & QA | 20% |

## v0.55.7
Added a callback seam at the live FFmpeg capture reader: each chunk is passed with source PTS and sample rate to an optional PCM output callback before the VAD/ASR queue. Added a bridge adapter and controller attach/detach method. Exceptions are counted/reported without stopping capture. This is not enabled by default and does not yet automatically connect the Qt player/device, resample 16 kHz capture to a device format, or provide a unified A/V clock.

## Known validation limits
PySide6 unavailable locally (DNS/network limitation), so 2 GUI tests skip. No verified Windows build/installer, actual device playback, live IPTV, or real Whisper/Piper/Gemini test is claimed.

## GitHub source status
This repository still contains release metadata, not the complete application source. The full v0.55.7 archive is stored in ChatGPT Library; full source transfer to GitHub remains outstanding.

Use only lawful streams; no DRM, authentication, or geoblock bypass.
