# Live Dubbing

Windows desktop application for internet TV playback and intelligent Persian live dubbing.

## Latest local release snapshot
- Version: **v0.52.14**
- Archive: `live_dubbing_app_v0_52_14.zip` (68 files; ZIP integrity verified; no cache files)
- SHA-256: `c75e506e81150dc0447a33630a7f3e1ef0c6e27d4069bf9614e9410550c724c9`
- Tests: **178 passed, 2 skipped, 29 subtests passed**
- `compileall`: passed

## Current change
The PCM WAV mixer now validates that decoded sample data length matches declared frame/channel/sample-width dimensions and normalizes malformed/truncated WAV data to `MixError`. Added regression tests.

## Scope
IPTV catalog/import, stream health, FFmpeg playback/audio capture, VAD/ASR translation-to-speech pipeline, timing, recovery, telemetry, and Qt desktop UI.

## Validation limits
Qt runtime, Windows packaging, real Whisper/Piper/Gemini provider execution, live IPTV, and synchronized A/V dubbing have not been validated in this environment. Legal streams only; no DRM/authentication/geoblock circumvention.

## Repository transfer status
This repository contains release metadata and bootstrap documentation. The complete project source tree has not yet been uploaded to GitHub.
