# Live Dubbing

Windows desktop application for internet TV playback and intelligent Persian live dubbing.

## Latest source release snapshot
- Version: **v0.53.0**
- Archive: `live_dubbing_app_v0_53_0.zip` (75 files; ZIP integrity verified; no cache files)
- SHA-256: `59089cad6212beea1c0cf0351f81d8fd4d7b65e881a3614c7ddc6d8a982223c7`
- Tests: **271 passed, 2 skipped, 70 subtests passed**
- `compileall`: passed

## Current milestone
Introduced `TimedPCMBuffer`, a source-PTS-based mono PCM chunk aligner for rendering exactly-sized blocks with silence gaps, retained cross-block chunks, overlap summing and int16 saturation. This is a scheduling primitive only; it is not yet wired into live playback.

## GitHub source-transfer status
This repository currently mirrors release metadata only. The full 75-file v0.53.0 snapshot is archived in the ChatGPT Library as `live_dubbing_app_v0_53_0.zip`; it is **not yet committed to this GitHub repository**, and packaged Actions workflows are not active here. No GitHub CI run is claimed.

## Scope
IPTV catalog/import, stream health, FFmpeg playback/audio capture, VAD/ASR translation-to-speech pipeline, timing, recovery, telemetry, and Qt desktop UI.

## Validation limits
2 GUI tests skipped locally because PySide6 is unavailable and network/DNS prevents installing it. Windows GUI/build/installer smoke checks, real Whisper/Piper/Gemini execution, live IPTV, and synchronized A/V dubbing remain unvalidated. Legal streams only; no DRM/authentication/geoblock circumvention.
