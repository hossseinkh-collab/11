# Live Dubbing

Windows desktop application for internet TV playback and intelligent Persian live dubbing.

## Latest source release snapshot
- Version: **v0.52.38**
- Archive: `live_dubbing_app_v0_52_38.zip` (72 files; ZIP integrity verified; no cache files)
- SHA-256: `9c00775f1332ba99a6428e38e2c813db2f2119b6a41098cc5e3b4a106a03d7bb`
- Tests: **221 passed, 2 skipped, 48 subtests passed**
- `compileall`: passed

## Current change
FFplay lifecycle operations are serialized across concurrent start/stop calls so a replacement playback process cannot spawn while its predecessor is still terminating or being reaped. A concurrency regression test verifies the sequencing. The executable supports `--smoke-test`, which constructs the GUI, checks key widgets and initial idle-control states, then validates clean shutdown. Windows CI is configured to build the portable app, run the frozen smoke test, compile the Inno Setup installer, install into a temporary directory, smoke-test the installed executable, uninstall silently, and publish both artifacts only after all steps pass.

## Scope
IPTV catalog/import, stream health, FFmpeg playback/audio capture, VAD/ASR translation-to-speech pipeline, timing, recovery, telemetry, and Qt desktop UI.

## Validation limits
PySide6 is unavailable in the local environment, so two GUI-dependent tests were skipped. The Windows build, installer compile/install/uninstall, and frozen GUI smoke checks are configured but **not executed or verified in this run**. Real Whisper/Piper/Gemini provider execution, live IPTV, and synchronized A/V dubbing remain unvalidated. Legal streams only; no DRM/authentication/geoblock circumvention.

## Repository transfer status
The repository contains release metadata and bootstrap documentation, not the complete source tree. The full source snapshot is provided in the verified ZIP artifact.
