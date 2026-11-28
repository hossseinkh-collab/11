# Live Dubbing

Windows desktop application for internet TV playback and intelligent Persian live dubbing.

## Latest source release snapshot
- Version: **v0.55.0**
- Archive: `live_dubbing_app_v0_55_0.zip` (75 files; ZIP integrity verified; no cache files)
- SHA-256: `6ed4681254e15f2777ab44ec1da7df2a5122869296ae32d5350148ca13188644`
- Tests: **281 passed, 2 skipped, 70 subtests passed**
- `compileall`: passed

## Current milestone
Added `TimestampedPCMMixerSink`: it converts Piper WAV to target mono PCM, queues speech at source PTS, supports playback-rate adjustment, and exposes `process_original()` as the original-PCM callback seam. `play_at` requires an explicit monotonic-to-source PTS mapper. Not yet wired to Qt/FFmpeg output.

## GitHub source-transfer status
This repository currently mirrors release metadata only. The full 75-file v0.55.0 snapshot is archived in the ChatGPT Library as `live_dubbing_app_v0_55_0.zip`; it is **not yet committed to this GitHub repository**, and packaged Actions workflows are not active here. No GitHub CI run is claimed.

## Scope
IPTV catalog/import, stream health, FFmpeg playback/audio capture, VAD/ASR translation-to-speech pipeline, timing, recovery, telemetry, and Qt desktop UI.

## Validation limits
2 GUI tests skipped locally because PySide6 is unavailable and network/DNS prevents installing it. Windows GUI/build/installer smoke checks, real Whisper/Piper/Gemini execution, live IPTV, and synchronized A/V dubbing remain unvalidated. Legal streams only; no DRM/authentication/geoblock circumvention.
