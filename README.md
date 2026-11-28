# Live Dubbing

Windows desktop application for internet TV playback and intelligent Persian live dubbing.

## Latest source release snapshot
- Version: **v0.52.54**
- Archive: `live_dubbing_app_v0_52_54.zip` (75 files; ZIP integrity verified; no cache files)
- SHA-256: `6df08f015f480127103a0d120e5fa4a377c7887c87ff8f9e6abf78b23f140741`
- Tests: **261 passed, 2 skipped, 64 subtests passed**
- `compileall`: passed

## Current change
CI test workflow now installs PySide6 on both Ubuntu and Windows runners and uses `QT_QPA_PLATFORM=offscreen` for headless test execution. Local PySide6 install was attempted but network/DNS is unavailable. The updated workflow is included in the source ZIP; this GitHub repository remains release metadata only, so the workflow is not active here until the full source tree and workflow are committed.

Previous change: dependency-free WAV-to-mixer PCM16 adapter for Piper output validates uncompressed PCM16 mono/stereo, maps channels and linearly converts sample rate. This is not yet connected to live playback; interpolation is basic.

Previous: backend-neutral stateful PCM block mixer for aligned 16-bit mono/stereo with ducking, envelope continuity, linked limiter and reset. Not yet wired to live player.

Prior improvements: capture-age freshness policy, smart late-speech cutoff, frozen video-clock calibration snapshots, capture chunk-start mapping, immutable ASR timing snapshots, reconnect callback generation isolation, audio silence/starvation diagnostics, capture termination classification, bounded reconnect retry and safe FFmpeg/FFplay lifecycle.

## Scope
IPTV catalog/import, stream health, FFmpeg playback/audio capture, VAD/ASR translation-to-speech pipeline, timing, recovery, telemetry, and Qt desktop UI.

## Validation limits
PySide6 could not be installed locally because this environment has no network/DNS; 2 GUI tests therefore skipped locally. Windows build/installer/GUI smoke checks, real Whisper/Piper/Gemini provider execution, live IPTV, and synchronized A/V dubbing remain unvalidated. Legal streams only; no DRM/authentication/geoblock circumvention.

## Repository transfer status
This repository contains release metadata/bootstrap documentation, not the full source tree. The full source snapshot is provided in the verified ZIP.
