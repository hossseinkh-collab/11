# Live Dubbing

Windows desktop application for internet TV playback and intelligent Persian live dubbing.

## Latest source release snapshot
- Version: **v0.52.52**
- Archive: `live_dubbing_app_v0_52_52.zip` (73 files; ZIP integrity verified; no cache files)
- SHA-256: `a74dc6b3820fd67f12a7f5061207ff25761fadd73f85c3c0a4582efa10efab5b`
- Tests: **255 passed, 2 skipped, 64 subtests passed**
- `compileall`: passed

## Current change
Added a backend-neutral stateful PCM block mixer: aligned 16-bit mono/stereo PCM, speech-driven ducking with envelope continuity across blocks, linked stereo limiter, reset and validation. It is not connected to the live player yet.

Previous change: the translation/TTS queue supports an opt-in capture-age cutoff: ASR segments submitted recently but representing audio captured too long ago are proactively purged from the waiting queue. This complements queue-submission-age freshness; counters and diagnostics distinguish capture-age from queue-age drops. Active provider work is not forcibly interrupted by this queue policy. Regression tests cover stale capture purge and invalid cutoff values.

Prior improvements: smart late-speech cutoff at the playback sink, frozen video-clock calibration snapshots, capture chunk-start mapping, per-chunk immutable ASR timing, reconnect callback generation isolation, audio silence/starvation diagnostics, capture termination classification, bounded reconnect retry and safe FFmpeg/FFplay lifecycle.

## Scope
IPTV catalog/import, stream health, FFmpeg playback/audio capture, VAD/ASR translation-to-speech pipeline, timing, recovery, telemetry, and Qt desktop UI.

## Validation limits
Two GUI-dependent tests were skipped because PySide6 is unavailable locally. Windows build/installer/GUI smoke checks, real Whisper/Piper/Gemini provider execution, live IPTV, and synchronized A/V dubbing remain unvalidated. Legal streams only; no DRM/authentication/geoblock circumvention.

## Repository transfer status
This repository contains release metadata/bootstrap documentation, not the full source tree. The full source snapshot is provided in the verified ZIP.
