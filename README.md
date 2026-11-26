# Live Dubbing

Windows desktop application for internet TV playback and intelligent Persian live dubbing.

## Latest local release snapshot
- Version: **v0.52.16**
- Archive: `live_dubbing_app_v0_52_16.zip` (68 files; ZIP integrity verified; no cache files)
- SHA-256: `2713ca5bfd1fb0dbcd45468f3326a110f9acf0dd797bce4e6b664c4d22daf546`
- Tests: **181 passed, 2 skipped, 29 subtests passed**
- `compileall`: passed

## Current change
Playback result telemetry now reports original monotonic target and end-to-end target lateness separately from actual launch slip. This avoids reporting stale retained dialogue as on-time merely because it is launched ASAP. Regression test added.

## Scope
IPTV catalog/import, stream health, FFmpeg playback/audio capture, VAD/ASR translation-to-speech pipeline, timing, recovery, telemetry, and Qt desktop UI.

## Validation limits
Qt runtime, Windows packaging, real Whisper/Piper/Gemini provider execution, live IPTV, and synchronized A/V dubbing have not been validated in this environment. Legal streams only; no DRM/authentication/geoblock circumvention.

## Repository transfer status
This repository contains release metadata and bootstrap documentation. The complete project source tree has not yet been uploaded to GitHub.
