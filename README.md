# Live Dubbing

Windows desktop application for internet TV playback and intelligent Persian live dubbing.

## Latest source release snapshot
- Version: **v0.52.51**
- Archive: `live_dubbing_app_v0_52_51.zip` (73 files; ZIP integrity verified; no cache files)
- SHA-256: `920abf50dde37240d1fb3d2a2100b906fc6d0c95d3cd503ae9504f0f9b6f1939`
- Tests: **251 passed, 2 skipped, 64 subtests passed**
- `compileall`: passed

## Current change
The offline PCM mixer now applies a configurable short fade-in/out to dubbed overlays (default 5 ms; 0–250 ms; 0 disables it) to reduce abrupt sample edges/clicks. It remains disconnected from live playback.

Previous change: the translation/TTS queue supports an opt-in capture-age cutoff: ASR segments submitted recently but representing audio captured too long ago are proactively purged from the waiting queue. This complements queue-submission-age freshness; counters and diagnostics distinguish capture-age from queue-age drops. Active provider work is not forcibly interrupted by this queue policy. Regression tests cover stale capture purge and invalid cutoff values.

Prior improvements: smart late-speech cutoff at the playback sink, frozen video-clock calibration snapshots, capture chunk-start mapping, per-chunk immutable ASR timing, reconnect callback generation isolation, audio silence/starvation diagnostics, capture termination classification, bounded reconnect retry and safe FFmpeg/FFplay lifecycle.

## Scope
IPTV catalog/import, stream health, FFmpeg playback/audio capture, VAD/ASR translation-to-speech pipeline, timing, recovery, telemetry, and Qt desktop UI.

## Validation limits
Two GUI-dependent tests were skipped because PySide6 is unavailable locally. Windows build/installer/GUI smoke checks, real Whisper/Piper/Gemini provider execution, live IPTV, and synchronized A/V dubbing remain unvalidated. Legal streams only; no DRM/authentication/geoblock circumvention.

## Repository transfer status
This repository contains release metadata/bootstrap documentation, not the full source tree. The full source snapshot is provided in the verified ZIP.
