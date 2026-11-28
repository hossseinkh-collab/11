# Live Dubbing

Windows desktop application for internet TV playback and intelligent Persian live dubbing.

## Latest source release snapshot
- Version: **v0.52.50**
- Archive: `live_dubbing_app_v0_52_50.zip` (73 files; ZIP integrity verified; no cache files)
- SHA-256: `b22a852ef58ec606096189eb42b5f465b8d7efac1c65873b204baf607d50f79d`
- Tests: **248 passed, 2 skipped, 61 subtests passed**
- `compileall`: passed

## Current change
The translation/TTS queue supports an opt-in capture-age cutoff: ASR segments submitted recently but representing audio captured too long ago are proactively purged from the waiting queue. This complements queue-submission-age freshness; counters and diagnostics distinguish capture-age from queue-age drops. Active provider work is not forcibly interrupted by this queue policy. Regression tests cover stale capture purge and invalid cutoff values.

Prior improvements: smart late-speech cutoff at the playback sink, frozen video-clock calibration snapshots, capture chunk-start mapping, per-chunk immutable ASR timing, reconnect callback generation isolation, audio silence/starvation diagnostics, capture termination classification, bounded reconnect retry and safe FFmpeg/FFplay lifecycle.

## Scope
IPTV catalog/import, stream health, FFmpeg playback/audio capture, VAD/ASR translation-to-speech pipeline, timing, recovery, telemetry, and Qt desktop UI.

## Validation limits
Two GUI-dependent tests were skipped because PySide6 is unavailable locally. Windows build/installer/GUI smoke checks, real Whisper/Piper/Gemini provider execution, live IPTV, and synchronized A/V dubbing remain unvalidated. Legal streams only; no DRM/authentication/geoblock circumvention.

## Repository transfer status
This repository contains release metadata/bootstrap documentation, not the full source tree. The full source snapshot is provided in the verified ZIP.
