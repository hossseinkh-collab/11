# Live Dubbing

Windows desktop application for internet TV playback and intelligent Persian live dubbing.

## Latest source release snapshot
- Version: **v0.54.0**
- Archive: `live_dubbing_app_v0_54_0.zip` (75 files; ZIP integrity verified; no cache files)
- SHA-256: `baa3bdf7d9c60ee96282e0042648a8304ada81113f22050134366137c796da79`
- Tests: **275 passed, 2 skipped, 70 subtests passed**
- `compileall`: passed

## Current milestone
Added `RealtimeTimedAudioMixer`, combining source-PTS dub scheduling with the stateful realtime ducking/limiter mixer. It aligns dubbed PCM with each original audio block, supports mono dub centered into stereo, and clears pending speech on large source timestamp discontinuities. This adapter is device-independent and is **not yet connected to Qt/FFmpeg output**.

## GitHub source-transfer status
This repository currently mirrors release metadata only. The full 75-file v0.54.0 snapshot is archived in the ChatGPT Library as `live_dubbing_app_v0_54_0.zip`; it is **not yet committed to this GitHub repository**, and packaged Actions workflows are not active here. No GitHub CI run is claimed.

## Scope
IPTV catalog/import, stream health, FFmpeg playback/audio capture, VAD/ASR translation-to-speech pipeline, timing, recovery, telemetry, and Qt desktop UI.

## Validation limits
2 GUI tests skipped locally because PySide6 is unavailable and network/DNS prevents installing it. Windows GUI/build/installer smoke checks, real Whisper/Piper/Gemini execution, live IPTV, and synchronized A/V dubbing remain unvalidated. Legal streams only; no DRM/authentication/geoblock circumvention.
