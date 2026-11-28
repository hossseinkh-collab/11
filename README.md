# Live Dubbing

Windows desktop application for internet TV playback and intelligent Persian live dubbing.

## Latest source release snapshot
- Version: **v0.52.42**
- Archive: `live_dubbing_app_v0_52_42.zip` (72 files; ZIP integrity verified; no cache files)
- SHA-256: `8780a9a281f9b36122430468d59469fd6ee1209efe22f537e72512440a681301`
- Tests: **230 passed, 2 skipped, 53 subtests passed**
- `compileall`: passed
- Workflow YAML and version alignment: passed

## Current change
FFmpeg capture exit code is retained after shutdown; ingest reports unexpected EOF, normal zero exit, and non-zero decoder exit separately. Non-zero exit is exposed as an ingest error for controller reconnect diagnostics. Regression tests cover exit-code retention and clean/error EOF status. Initial capture startup failures also use the bounded reconnect policy. Live ingest start/stop is serialized and refuses restart while prior threads remain active after a timed-out shutdown. FFmpeg capture shutdown escalates terminate to kill, closes pipes, and joins stderr reader; FFplay lifecycle operations are serialized. Windows CI is configured to build the portable app, run the frozen smoke test, compile the Inno Setup installer, install into a temporary directory, smoke-test the installed executable, uninstall silently, and publish both artifacts only after all steps pass.

## Scope
IPTV catalog/import, stream health, FFmpeg playback/audio capture, VAD/ASR translation-to-speech pipeline, timing, recovery, telemetry, and Qt desktop UI.

## Validation limits
PySide6 is unavailable in the local environment, so two GUI-dependent tests were skipped. The Windows build, installer compile/install/uninstall, and frozen GUI smoke checks are configured but **not executed or verified in this run**. Real Whisper/Piper/Gemini provider execution, live IPTV, and synchronized A/V dubbing remain unvalidated. Legal streams only; no DRM/authentication/geoblock circumvention.

## Repository transfer status
The repository contains release metadata and bootstrap documentation, not the complete source tree. The full source snapshot is provided in the verified ZIP artifact.
