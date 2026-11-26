# Live Dubbing

Windows desktop application for internet TV playback and intelligent Persian live dubbing.

## Snapshot
- Current local snapshot: **v0.52.12**
- Latest packaged archive: `live_dubbing_app_v0_52_12.zip`
- Archive SHA-256: `ee8d93c38e1611406017fdcd9a01049e6931afad20a0527597909032f4a02eb2`
- Reported automated tests: **174 passed, 2 skipped** (local environment; no Windows runtime or real-provider validation claimed).
- Compile check: `compileall` passed in the local development environment.

## Scope
The project combines IPTV catalog/import, stream health checks, FFmpeg playback/audio capture, VAD/ASR translation-to-speech pipeline, timing, recovery, telemetry, and a Qt desktop interface. Legal streams only; no DRM/authentication/geoblock circumvention.

## Validation limits
PySide6 runtime and Windows packaging could not be verified in the current environment. Live-stream, real Whisper/Piper/Gemini provider execution, and synchronized A/V dubbing are not claimed as tested.

## Source status
This repository has been initialized and this project snapshot information committed. The complete source tree has **not yet been uploaded** in this commit; that is the next Git transfer step.
