# Live Dubbing

Windows desktop application for internet TV playback and intelligent Persian live dubbing.

## Latest source release snapshot
- Version: **v0.52.39**
- Archive: `live_dubbing_app_v0_52_39.zip` (72 files; ZIP integrity verified; no cache files)
- SHA-256: `a7b8c4dd4c592f3b58e9d64cb708eee240eee3c17fd64c25df85ad1f03313f60`
- Tests: **223 passed, 2 skipped, 48 subtests passed**
- `compileall`: passed

## Current change
FFmpeg capture shutdown escalates from terminate to kill after bounded waits, closes both pipes, and joins the stderr-drain worker with a timeout. Capture startup errors are surfaced as `CaptureUnavailable`, and start/stop lifecycle calls are serialized. Regression tests cover hung-process escalation and startup failure. FFplay playback lifecycle is also serialized against Stop. Windows CI is configured to build the portable app, run the frozen smoke test, compile the Inno Setup installer, install into a temporary directory, smoke-test the installed executable, uninstall silently, and publish both artifacts only after all steps pass.

## Scope
IPTV catalog/import, stream health, FFmpeg playback/audio capture, VAD/ASR translation-to-speech pipeline, timing, recovery, telemetry, and Qt desktop UI.

## Validation limits
PySide6 is unavailable in the local environment, so two GUI-dependent tests were skipped. The Windows build, installer compile/install/uninstall, and frozen GUI smoke checks are configured but **not executed or verified in this run**. Real Whisper/Piper/Gemini provider execution, live IPTV, and synchronized A/V dubbing remain unvalidated. Legal streams only; no DRM/authentication/geoblock circumvention.

## Repository transfer status
The repository contains release metadata and bootstrap documentation, not the complete source tree. The full source snapshot is provided in the verified ZIP artifact.
