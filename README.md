# Live Dubbing

Windows desktop application prototype for lawful internet-TV playback and Persian live dubbing.

## Latest release snapshot
- Version: **v0.55.38**
- Package: `live_dubbing_app_v0_55_38.zip` (81 files; ZIP integrity verified)
- SHA-256: `8138264abeeef819e199d99d7df194681a4a0d75ce37f160801579a0e6f17f56`
- Tests: **354 passed, 2 skipped, 89 subtests**
- `compileall`: passed
- FFmpeg synthetic A/V smoke: 3.000 s audio decoded, 24 PCM chunks, 75 video packets, 2.960 s video PTS span.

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

## v0.55.38
FFprobe packet timestamp monitor now parses the first valid time-base ratio from multi-line metadata output, fixing startup for MPEG-TS sources that can return repeated time_base lines. A regression test generates a local TS source and runs the actual timestamp monitor. Added `scripts/av_capture_smoke.py` to generate synthetic A/V, decode 16-kHz PCM and observe video packets.

## Validation limits
Local FFmpeg plumbing is verified, but the smoke test does not verify renderer/device playback or presentation synchronization. PySide6 unavailable locally, so 2 GUI tests skip. No Windows build/installer, IPTV live-stream, or real Whisper/Piper/Gemini test is claimed.

## GitHub source status
Repository currently holds release metadata, not the full application source. Complete source upload remains pending.

Use only lawful streams; no DRM, authentication, or geoblock bypass
