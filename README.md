# Live Dubbing

Windows desktop application for internet TV playback and intelligent Persian live dubbing.

## Latest source release snapshot
- Version: **v0.52.46**
- Archive: `live_dubbing_app_v0_52_46.zip` (73 files; ZIP integrity verified; no cache files)
- SHA-256: `5194cb020c76eece7270bfc06a272912f2bb74107b063e2103c5bf4f9aa589ba`
- Tests: **240 passed, 2 skipped, 57 subtests passed**
- `compileall`: passed

## Current change
Captured PCM chunks carry an immutable timeline calibration snapshot into VAD/ASR processing. Recognition timestamps use the snapshot captured with that chunk; later timeline drift updates or discontinuity re-anchors cannot retroactively shift already-captured segments. Added regression coverage for mapping across a later re-anchor.

Session-bound ASR callbacks are invalidated on reconnect to reject late results from previous streams. Live ingest also reports PCM silence/starvation and machine-readable capture termination reasons. Capture lifecycle, bounded retries, FFmpeg shutdown, and FFplay lifecycle have regression coverage.

## Scope
IPTV catalog/import, stream health, FFmpeg playback/audio capture, VAD/ASR translation-to-speech pipeline, timing, recovery, telemetry, and Qt desktop UI.

## Validation limits
Two GUI-dependent tests were skipped because PySide6 is unavailable in the local environment. Windows build/installer and GUI smoke checks, real Whisper/Piper/Gemini provider execution, live IPTV, and synchronized A/V dubbing remain unvalidated. Legal streams only; no DRM/authentication/geoblock circumvention.

## Repository transfer status
The repository contains release metadata and bootstrap documentation, not the complete source tree. The full source snapshot is provided in the verified ZIP artifact.
