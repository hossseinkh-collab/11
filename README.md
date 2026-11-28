# Live Dubbing

Windows desktop application for internet TV playback and intelligent Persian live dubbing.

## Latest local release snapshot
- Version: **v0.52.17**
- Archive: `live_dubbing_app_v0_52_17.zip` (68 files; ZIP integrity verified; no cache files)
- SHA-256: `dfa2b9f17c7a9cbc7244b427cb592072e36fcd507611ac267ba4921a03dcae59`
- Tests: **181 passed, 3 skipped, 29 subtests passed**
- `compileall`: passed

## Current change
The frozen Windows executable now supports `--smoke-test`; CI launches the packaged GUI, verifies essential widgets and initial control state, and confirms clean shutdown before publishing the artifact.

## Scope
IPTV catalog/import, stream health, FFmpeg playback/audio capture, VAD/ASR translation-to-speech pipeline, timing, recovery, telemetry, and Qt desktop UI.

## Validation limits
PySide6 was not installed locally, so GUI smoke tests skipped here. Windows build and frozen-app smoke have not yet run in this turn. Real Whisper/Piper/Gemini provider execution, live IPTV, and synchronized A/V dubbing remain unvalidated. Legal streams only; no DRM/authentication/geoblock circumvention.

## Repository transfer status
The repository currently contains release metadata and bootstrap documentation, not the complete source tree. The source ZIP is available as a verified release snapshot.
