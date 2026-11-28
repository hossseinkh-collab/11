# Live Dubbing

Windows desktop application for internet TV playback and intelligent Persian live dubbing.

## Latest source release snapshot
- Version: **v0.52.35**
- Archive: `live_dubbing_app_v0_52_35.zip` (70 files; ZIP integrity verified; no cache files)
- SHA-256: `b4d96127c24d4b3f561e17fa9f23d891c6077ef78a98cc9ba73334ad156246fe`
- Tests: **216 passed, 2 skipped, 43 subtests passed**
- `compileall`: passed
- Workflow YAML validation: passed

## Current change
The executable supports `--smoke-test`, which constructs the GUI, checks key widgets and initial idle-control states, then validates clean shutdown. Windows CI is configured to build the portable app, run the frozen smoke test, compile the Inno Setup installer, install into a temporary directory, smoke-test the installed executable, uninstall silently, and publish both artifacts only after all steps pass.

## Scope
IPTV catalog/import, stream health, FFmpeg playback/audio capture, VAD/ASR translation-to-speech pipeline, timing, recovery, telemetry, and Qt desktop UI.

## Validation limits
PySide6 is unavailable in the local environment, so two GUI-dependent tests were skipped. The Windows build, installer compile/install/uninstall, and frozen GUI smoke checks are configured but **not executed or verified in this run**. Real Whisper/Piper/Gemini provider execution, live IPTV, and synchronized A/V dubbing remain unvalidated. Legal streams only; no DRM/authentication/geoblock circumvention.

## Repository transfer status
The repository contains release metadata and bootstrap documentation, not the complete source tree. The full source snapshot is provided in the verified ZIP artifact.
