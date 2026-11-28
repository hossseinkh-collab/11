# Live Dubbing

Windows desktop application for internet TV playback and intelligent Persian live dubbing.

## Latest source release snapshot
- Version: **v0.52.36**
- Archive: `live_dubbing_app_v0_52_36.zip` (72 files; ZIP integrity verified; no cache files)
- SHA-256: `5e7bd0f42d827bd5be91c23b4ea236a342d871da9b496317640c243d86cb51ea`
- Tests: **218 passed, 2 skipped, 43 subtests passed**
- `compileall`: passed
- Workflow YAML validation: passed

## Current change
The executable supports `--smoke-test`, which constructs the GUI, checks key widgets and initial idle-control states, then validates clean shutdown. Windows CI now wraps smoke launches in a 60-second timeout, captures diagnostics, and kills hangs; installer and uninstaller exit codes are checked explicitly. Windows CI is configured to build the portable app, run the frozen smoke test, compile the Inno Setup installer, install into a temporary directory, smoke-test the installed executable, uninstall silently, and publish both artifacts only after all steps pass.

## Scope
IPTV catalog/import, stream health, FFmpeg playback/audio capture, VAD/ASR translation-to-speech pipeline, timing, recovery, telemetry, and Qt desktop UI.

## Validation limits
PySide6 is unavailable in the local environment, so two GUI-dependent tests were skipped. The Windows build, installer compile/install/uninstall, and frozen GUI smoke checks are configured but **not executed or verified in this run**. Real Whisper/Piper/Gemini provider execution, live IPTV, and synchronized A/V dubbing remain unvalidated. Legal streams only; no DRM/authentication/geoblock circumvention.

## Repository transfer status
The repository contains release metadata and bootstrap documentation, not the complete source tree. The full source snapshot is provided in the verified ZIP artifact.
