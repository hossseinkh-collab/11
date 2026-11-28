# Live Dubbing

Windows desktop application for internet TV playback and intelligent Persian live dubbing.

## Latest source release snapshot
- Version: **v0.54.1**
- Archive: `live_dubbing_app_v0_54_1.zip` (75 files; ZIP integrity verified; no cache files)
- SHA-256: `f22395e7fe9002b5fdfa186d7a9b2e1d81dcb9a06e4eb7b4f0d96dab80abdfc4`
- Tests: **278 passed, 2 skipped, 70 subtests passed**
- `compileall`: passed

## Current milestone
Added `RealtimeTimedAudioMixer`, combining source-PTS dub scheduling with the realtime mixer. v0.54.1 adds thread-safe producer/render operations, a bounded pending-chunk queue and exposed drop accounting. Current suite: 278 passing. Still device-independent and **not yet connected to Qt/FFmpeg output**.

## GitHub source-transfer status
This repository currently mirrors release metadata only. The full 75-file v0.54.1 snapshot is archived in the ChatGPT Library as `live_dubbing_app_v0_54_1.zip`; it is **not yet committed to this GitHub repository**, and packaged Actions workflows are not active here. No GitHub CI run is claimed.

## Scope
IPTV catalog/import, stream health, FFmpeg playback/audio capture, VAD/ASR translation-to-speech pipeline, timing, recovery, telemetry, and Qt desktop UI.

## Validation limits
2 GUI tests skipped locally because PySide6 is unavailable and network/DNS prevents installing it. Windows GUI/build/installer smoke checks, real Whisper/Piper/Gemini execution, live IPTV, and synchronized A/V dubbing remain unvalidated. Legal streams only; no DRM/authentication/geoblock circumvention.
