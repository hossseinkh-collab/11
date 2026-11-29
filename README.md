# Live Dubbing

Windows desktop application prototype for lawful internet-TV playback and Persian live dubbing.

## Latest release snapshot
- Version: **v0.55.28**
- ZIP: [verified package](sandbox:/mnt/data/live_dubbing_app_v0_55_28.zip)
- SHA-256: `a42331cac3194206afd33176fbafaa76fbaa1cbe87c4e6c9f9ff01c7e7251b91`
- Tests: **337 passed, 2 skipped, 79 subtests**
- `compileall`: passed; ZIP integrity: passed (80 files)
- Fix: Stop invalidates capture adapter/session before stopping the audio output, blocking late callbacks from repopulating the FIFO. Restart re-arms a retained adapter with clean resampler state.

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

## v0.55.28
Coordinator Stop now invalidates capture adapter and bridge session before stopping the device, preventing callbacks during shutdown from refilling a cleared FIFO. Adapters can be rearmed on restart. Deterministic tests cover late callbacks, inactive callbacks and restart. Validation: 337 passed, 2 skipped, 79 subtests; compileall passed; archive integrity verified.

## Validation limits
PySide6 unavailable locally, so 2 GUI tests skip. No verified Windows build/installer, real device playback, live IPTV, or real Whisper/Piper/Gemini test is claimed.

## GitHub source status
Repository currently holds release metadata, not the full application source. Complete source upload remains pending.

Use only lawful streams; no DRM, authentication, or geoblock bypass.
