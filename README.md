# Live Dubbing

Windows desktop application for internet TV playback and intelligent Persian live dubbing.

## Latest source release snapshot
- Version: **v0.52.49**
- Archive: `live_dubbing_app_v0_52_49.zip` (73 files; ZIP integrity verified; no cache files)
- SHA-256: `cb6d8d63919b872229622e6091edf6a6b96f318ca222cb01ad145af143201bb7`
- Tests: **245 passed, 2 skipped, 57 subtests passed**
- `compileall`: passed

## Current change
FFplayAudioSink now supports an opt-in `late_policy="smart"`: moderately late clips are retained and scheduled ASAP, but very stale clips are dropped to prevent playing obsolete dialogue far behind the source. The configurable hard cutoff defaults to 3× `max_lateness` (at least `max_lateness`). Stale-drop clips do not reserve speech queue time or update catch-up feedback. Regression tests cover retain/drop behavior and cutoff validation.

Earlier timeline work includes frozen video-clock calibration snapshots, capture chunk-start mapping, per-chunk immutable ASR timing, and reconnect callback generation isolation. This remains a scheduling-policy improvement—not end-to-end A/V synchronization.

## Scope
IPTV catalog/import, stream health, FFmpeg playback/audio capture, VAD/ASR translation-to-speech pipeline, timing, recovery, telemetry, and Qt desktop UI.

## Validation limits
Two GUI-dependent tests were skipped because PySide6 is unavailable locally. Windows build/installer/GUI smoke checks, real Whisper/Piper/Gemini provider execution, live IPTV, and synchronized A/V dubbing remain unvalidated. Legal streams only; no DRM/authentication/geoblock circumvention.

## Repository transfer status
This repository contains release metadata/bootstrap documentation, not the full source tree. The full source snapshot is provided in the verified ZIP.
