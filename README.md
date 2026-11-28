# Live Dubbing

Windows desktop application for internet TV playback and intelligent Persian live dubbing.

## Latest source release snapshot
- Version: **v0.52.41**
- Archive: `live_dubbing_app_v0_52_41.zip` (72 files; ZIP integrity verified; no cache files)
- SHA-256: `b18f985bdbd4b6cad2ed600827b992cb6d66535b775ae8ae76daf29b0a1ba441`
- Tests: **227 passed, 2 skipped, 53 subtests passed**
- `compileall`: passed
- Workflow YAML and version alignment: passed

## Current change
Initial FFmpeg capture startup failures now use the configured bounded reconnect policy instead of terminating immediately. Successful recovery clears the startup error and reports retry count; exhaustion reports a final failure. Regression tests cover initial startup recovery and retry exhaustion. Live ingest start/stop is serialized and refuses restart while prior capture-reader or processing-worker threads remain active after timed-out shutdown. FFmpeg capture shutdown escalates terminate to kill after bounded waits, closes pipes, and joins its stderr reader. FFplay lifecycle operations are serialized. Windows CI is configured to build the portable app, run the frozen smoke test, compile the Inno Setup installer, install into a temporary directory, smoke-test the installed executable, uninstall silently, and publish both artifacts only after all steps pass.

## Scope
IPTV catalog/import, stream health, FFmpeg playback/audio capture, VAD/ASR translation-to-speech pipeline, timing, recovery, telemetry, and Qt desktop UI.

## Validation limits
PySide6 is unavailable in the local environment, so two GUI-dependent tests were skipped. The Windows build, installer compile/install/uninstall, and frozen GUI smoke checks are configured but **not executed or verified in this run**. Real Whisper/Piper/Gemini provider execution, live IPTV, and synchronized A/V dubbing remain unvalidated. Legal streams only; no DRM/authentication/geoblock circumvention.

## Repository transfer status
The repository contains release metadata and bootstrap documentation, not the complete source tree. The full source snapshot is provided in the verified ZIP artifact.
