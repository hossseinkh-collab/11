# Live Dubbing

Windows desktop application for internet TV playback and intelligent Persian live dubbing.

## Latest source release snapshot
- Version: **v0.52.57**
- Archive: `live_dubbing_app_v0_52_57.zip` (75 files; ZIP integrity verified; no cache files)
- SHA-256: `485787ba976216d4b0bd9594ae111890b884462cd1e9dfdfbd08e02a838915ee`
- Tests: **267 passed, 2 skipped, 70 subtests passed**
- `compileall`: passed

## Current change
Realtime PCM mixer accepts mono synthesized speech aligned by frame count with stereo original audio and centers the speech by duplicating it to both channels. Regression tests cover mono-to-stereo blocks and mismatched frame counts. The mixer is still a backend-neutral component, not connected to live playback.

## GitHub source-transfer status
This repository currently mirrors release metadata only. The full 75-file v0.52.57 snapshot has been uploaded to the ChatGPT Library as `live_dubbing_app_v0_52_57.zip`; it is **not yet committed to this GitHub repository**, and the packaged Actions workflows are not running here. I have not reported a GitHub CI run.

## Scope
IPTV catalog/import, stream health, FFmpeg playback/audio capture, VAD/ASR translation-to-speech pipeline, timing, recovery, telemetry, and Qt desktop UI.

## Validation limits
2 GUI tests skipped locally because PySide6 is unavailable and network/DNS prevents installing it. Windows GUI/build/installer smoke checks, real Whisper/Piper/Gemini execution, live IPTV, and synchronized A/V dubbing remain unvalidated. Legal streams only; no DRM/authentication/geoblock circumvention.
