# Live Dubbing

Windows desktop application for internet TV playback and intelligent Persian live dubbing.

## Latest local release snapshot
- Version: **v0.52.18**
- Archive: `live_dubbing_app_v0_52_18.zip` (69 files; ZIP integrity verified; no cache files)
- SHA-256: `bc32c9383f515ce535b2b8576b9493347c0e911bf2aba6e7eba31020db6bff44`
- Tests: **182 passed, 3 skipped, 29 subtests passed**
- `compileall`: passed

## Current change
Windows CI now compiles the Inno Setup installer, installs it into a temporary directory, runs the installed executable GUI smoke test, and silently uninstalls it before artifact publication.

## Scope
IPTV catalog/import, stream health, FFmpeg playback/audio capture, VAD/ASR translation-to-speech pipeline, timing, recovery, telemetry, and Qt desktop UI.

## Validation limits
PySide6 is unavailable locally, so GUI runtime smoke tests skipped here. The Windows build, installer compile/install/uninstall, and frozen GUI smoke checks are configured in CI but have not run/been verified in this turn. Real Whisper/Piper/Gemini provider execution, live IPTV, and synchronized A/V dubbing remain unvalidated. Legal streams only; no DRM/authentication/geoblock circumvention.

## Repository transfer status
The repository currently contains release metadata and bootstrap documentation, not the complete source tree. The source ZIP is available as a verified release snapshot.
