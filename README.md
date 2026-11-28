# Live Dubbing

Windows desktop application for internet TV playback and intelligent Persian live dubbing.

## Latest source release snapshot
- Version: **v0.52.37**
- Archive: `live_dubbing_app_v0_52_37.zip` (72 files; ZIP integrity verified; no cache files)
- SHA-256: `37836be07c19bdc7ba1e49df7b9eaedf9f34292f47c4a4cb81c55a7910f1c645`
- Tests: **220 passed, 2 skipped, 48 subtests passed**
- `compileall`: passed
- Workflow YAML validation: passed

## Current change
The executable supports `--smoke-test`, which constructs the GUI, checks key widgets and initial idle-control states, then validates clean shutdown. Reconnect reports if pending bridge tasks cannot drain within a bounded 2-second grace period before invalidating stale queued/in-flight dubbing. Bridge drain timeout values are validated (finite, non-negative, non-boolean) with regression tests. Windows CI is configured to build the portable app, run the frozen smoke test, compile the Inno Setup installer, install into a temporary directory, smoke-test the installed executable, uninstall silently, and publish both artifacts only after all steps pass.

## Scope
IPTV catalog/import, stream health, FFmpeg playback/audio capture, VAD/ASR translation-to-speech pipeline, timing, recovery, telemetry, and Qt desktop UI.

## Validation limits
PySide6 is unavailable in the local environment, so two GUI-dependent tests were skipped. The Windows build, installer compile/install/uninstall, and frozen GUI smoke checks are configured but **not executed or verified in this run**. Real Whisper/Piper/Gemini provider execution, live IPTV, and synchronized A/V dubbing remain unvalidated. Legal streams only; no DRM/authentication/geoblock circumvention.

## Repository transfer status
The repository contains release metadata and bootstrap documentation, not the complete source tree. The full source snapshot is provided in the verified ZIP artifact.
