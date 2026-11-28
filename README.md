# Live Dubbing

Windows desktop application for internet TV playback and intelligent Persian live dubbing.

## Latest source release snapshot
- Version: **v0.52.48**
- Archive: `live_dubbing_app_v0_52_48.zip` (73 files; ZIP integrity verified; no cache files)
- SHA-256: `59edff916b2cd71ed72c60c080b309cec043b716386e8cacc8841578a3dbb147`
- Tests: **243 passed, 2 skipped, 57 subtests passed**
- `compileall`: passed

## Current change
MediaSession now exposes a frozen video-clock calibration snapshot and PTS-to-monotonic mapping can optionally use it. Consumers can retain a stable target for a packet/frame even when later observations update clock drift or re-anchor the live timeline. Regression tests cover frozen mapping and invalid snapshot inputs. This is an API foundation for scheduling against a shared clock, not proof of end-to-end A/V synchronization.

Previous improvements: capture chunk-start timestamp estimation, immutable capture-timeline snapshots for ASR, stale callback invalidation on reconnect, audio silence/starvation diagnostics, capture termination classification, bounded reconnect retries, safe capture/player lifecycle and shutdown.

## Scope
IPTV catalog/import, stream health, FFmpeg playback/audio capture, VAD/ASR translation-to-speech pipeline, timing, recovery, telemetry, and Qt desktop UI.

## Validation limits
Two GUI-dependent tests were skipped because PySide6 is unavailable locally. Windows build/installer/GUI smoke checks, real Whisper/Piper/Gemini provider execution, live IPTV, and synchronized A/V dubbing remain unvalidated. Legal streams only; no DRM/authentication/geoblock circumvention.

## Repository transfer status
This repository contains release metadata/bootstrap documentation, not the full source tree. The full source snapshot is in the verified ZIP.
