# Live Dubbing

Windows desktop application prototype for lawful internet-TV playback and Persian live dubbing.

## Latest release snapshot
- Version: **v0.55.2**
- Source archive: `live_dubbing_app_v0_55_1.zip` (75 files; ZIP integrity and cache/secret-pattern checks passed)
- SHA-256: `941e718cc37a41f98bc6f609a8cf3f3136ce92b9e61a14278e8ddcd54f184616`
- Tests: **287 passed, 2 skipped, 76 subtests passed**
- `compileall`: passed

## Change in v0.55.2
Capture inactivity watchdog (15-second default, configurable/disableable) detects stalled PCM delivery, stops capture, and invokes the bounded reconnect flow. Continuous near-silence remains valid audio and does not trigger a reconnect. Capture idle time and a `CAPTURE STALLED` status are exposed in UI telemetry.

## Current milestone and limits
v0.55.0 introduced the timestamped PCM mixer sink, but it is not yet connected to Qt/FFmpeg output. No real Windows build/installer, GUI runtime, Whisper/Piper/Gemini API, live IPTV, or A/V synchronization is claimed. PySide6 installation was blocked locally by DNS/network; two GUI tests are skipped.

## GitHub transfer status
This repository currently contains release metadata only. The full source archive is preserved in the project Library, but it has not been committed here. No Actions workflows are present in this repository, so no GitHub CI run is claimed. Full source transfer and CI activation remain outstanding.

Access lawful streams only; no DRM, authentication, or geoblock bypass.
