# Live Dubbing

Windows desktop application prototype for lawful internet-TV playback and Persian live dubbing.

## Latest release snapshot
- Version: **v0.55.8**
- Archive: [full source ZIP](https://github.com/hossseinkh-collab/11/releases) (placeholder; archive stored in ChatGPT Library pending binary GitHub upload)
- SHA-256: `f45daaf43a4509f1228b0dd5fbc927aad0e6c0f9131a1b9f0a7e84c95f41386a`
- Tests: **308 passed, 2 skipped, 76 subtests passed**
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

## v0.55.8
Added `CapturePCMAdapter` to convert capture PCM to output sample rate and channel layout (basic linear interpolation/downmix), cumulative rate-conversion frame accounting to reduce chunk rounding drift, thread serialization for shared bridge mixer access, and `DubbingController.attach_pcm_playback_bridge()` convenience attachment across reconnecting ingest. Source PTS is preserved at the capture chunk boundary. This is not yet full live device playback; capture-to-output clock continuity, high-quality resampling, Qt audio/video integration and A/V sync remain outstanding.

## Known validation limits
PySide6 unavailable locally (DNS/network limitation), so 2 GUI tests skip. No verified Windows build/installer, actual device playback, live IPTV, or real Whisper/Piper/Gemini test is claimed.

## GitHub source status
This repository still contains release metadata, not the complete application source. The full v0.55.8 archive is stored in ChatGPT Library; full source transfer to GitHub remains outstanding.

Use only lawful streams; no DRM, authentication, or geoblock bypass.
