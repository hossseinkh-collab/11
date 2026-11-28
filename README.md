# Live Dubbing

Windows desktop application for internet TV playback and intelligent Persian live dubbing.

## Latest source release snapshot
- Version: **v0.52.56**
- Archive: `live_dubbing_app_v0_52_56.zip` (75 files; ZIP integrity verified; no cache files)
- SHA-256: `2f9fb97b2fe63d6fb3ff2e84123e4608b5724e62c335f202f58c367dbed931bb`
- Tests: **265 passed, 2 skipped, 70 subtests passed**
- `compileall`: passed

## Current change
Mixer settings validation now rejects booleans and non-numeric values with a stable `MixError` rather than leaking `TypeError`/conversion errors. Regression tests cover offline and real-time mixer initialization. Previous: WAV-to-PCM16 conversion preserves stereo channel separation when stereo output is requested, including resampling.

## GitHub source-transfer status
This repository currently mirrors release metadata only. The full 75-file source snapshot has been uploaded to the ChatGPT Library as `live_dubbing_app_v0_52_56.zip`; it is **not yet committed to this GitHub repository**, and the packaged Actions workflows are not running here. I have not reported a GitHub CI run.

## Scope
IPTV catalog/import, stream health, FFmpeg playback/audio capture, VAD/ASR translation-to-speech pipeline, timing, recovery, telemetry, and Qt desktop UI.

## Validation limits
2 GUI tests skipped locally because PySide6 is unavailable and network/DNS prevents installing it. Windows GUI/build/installer smoke checks, real Whisper/Piper/Gemini execution, live IPTV, and synchronized A/V dubbing remain unvalidated. Legal streams only; no DRM/authentication/geoblock circumvention.
