# Live Dubbing

Windows desktop application for internet TV playback and intelligent Persian live dubbing.

## Latest source release snapshot
- Version: **v0.52.44**
- Archive: `live_dubbing_app_v0_52_44.zip` (84 files; ZIP integrity verified; no cache files)
- SHA-256: `dc9951ca12cb16f466ca691f55cc9d410fdad3aae65cb99d03bd4c478621c86d`
- Tests: **236 passed, 2 skipped, 57 subtests passed**
- `compileall`: passed
- Workflow YAML and version alignment: passed

## Current change
Live ingest now monitors PCM RMS and chunk arrival, reports transition-only sustained-silence and audio-starvation diagnostics, and clears silence warnings on recovery; silence alone does not trigger reconnect. Ingest exposes a machine-readable capture termination classification (`user_stop`, `eof_clean`, `eof_unknown`, `process_error`) alongside the human-readable diagnostics. This helps distinguish deliberate stop from a clean stream end, unknown EOF, or FFmpeg failure. Regression coverage verifies the classifications. Initial FFmpeg capture startup failures use bounded reconnect retries. Live ingest start/stop is serialized and refuses restart while prior reader/worker threads remain active after a timed-out shutdown. FFmpeg capture shutdown escalates terminate to kill, closes pipes, and joins its stderr reader. FFplay lifecycle operations are serialized. Windows CI is configured to build the portable app, run the frozen smoke test, compile the Inno Setup installer, install into a temporary directory, smoke-test the installed executable, uninstall silently, and publish both artifacts only after all steps pass.

## Scope
IPTV catalog/import, stream health, FFmpeg playback/audio capture, VAD/ASR translation-to-speech pipeline, timing, recovery, telemetry, and Qt desktop UI.

## Validation limits
PySide6 is unavailable in the local environment, so two GUI-dependent tests were skipped. The Windows build, installer compile/install/uninstall, and frozen GUI smoke checks are configured but **not executed or verified in this run**. Real Whisper/Piper/Gemini provider execution, live IPTV, and synchronized A/V dubbing remain unvalidated. Legal streams only; no DRM/authentication/geoblock circumvention.

## Repository transfer status
The repository contains release metadata and bootstrap documentation, not the complete source tree. The full source snapshot is provided in the verified ZIP artifact.
