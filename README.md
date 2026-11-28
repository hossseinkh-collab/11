# Live Dubbing

Windows desktop application for internet TV playback and intelligent Persian live dubbing.

## Latest source release snapshot
- Version: **v0.52.40**
- Archive: `live_dubbing_app_v0_52_40.zip` (72 files; ZIP integrity verified; no cache files)
- SHA-256: `4215f8ab45fb26faf69b7f4371b1a85ce1e474ee38e709f7d1267d3ab8213a98`
- Tests: **225 passed, 2 skipped, 53 subtests passed**
- `compileall`: passed

## Current change
Live ingest start/stop lifecycle is serialized and refuses restart while previous capture-reader or processing-worker threads remain active after a timed-out stop. Successful stop clears thread references; stop timeout values are validated. Regression tests cover a blocked ASR worker and invalid timeout inputs. FFmpeg capture shutdown escalates terminate to kill after bounded waits, closes both pipes, and joins the stderr-drain worker with a timeout. FFplay lifecycle is also serialized. Windows CI is configured to build the portable app, run the frozen smoke test, compile the Inno Setup installer, install into a temporary directory, smoke-test the installed executable, uninstall silently, and publish both artifacts only after all steps pass.

## Scope
IPTV catalog/import, stream health, FFmpeg playback/audio capture, VAD/ASR translation-to-speech pipeline, timing, recovery, telemetry, and Qt desktop UI.

## Validation limits
PySide6 is unavailable in the local environment, so two GUI-dependent tests were skipped. The Windows build, installer compile/install/uninstall, and frozen GUI smoke checks are configured but **not executed or verified in this run**. Real Whisper/Piper/Gemini provider execution, live IPTV, and synchronized A/V dubbing remain unvalidated. Legal streams only; no DRM/authentication/geoblock circumvention.

## Repository transfer status
The repository contains release metadata and bootstrap documentation, not the complete source tree. The full source snapshot is provided in the verified ZIP artifact.
