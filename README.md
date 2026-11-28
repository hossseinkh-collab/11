# Live Dubbing

Windows desktop application for internet TV playback and intelligent Persian live dubbing.

## Latest source release snapshot
- Version: **v0.52.47**
- Archive: `live_dubbing_app_v0_52_47.zip` (73 files; ZIP integrity verified; no cache files)
- SHA-256: `c5b62fbd28477e6ad29446c8d69f432de65c85c810fd9755b6adf91c1fb92ac3`
- Tests: **241 passed, 2 skipped, 57 subtests passed**
- `compileall`: passed

## Current change
Capture timeline calibration now maps each chunk's first-sample PTS to estimated monotonic chunk-start time by subtracting the chunk duration from read-completion arrival. Raw arrival remains the input for audio-health and arrival-skew diagnostics. Integration coverage confirms the mapping for short chunks and segment timestamp propagation.

Prior improvements: immutable per-chunk timeline snapshots prevent later re-anchors from shifting older ASR results; session-bound callbacks invalidate old ASR results on reconnect; silence/starvation diagnostic and capture termination reasons; bounded reconnect retry, safe lifecycle and FFmpeg shutdown.

## Scope
IPTV catalog/import, stream health, FFmpeg playback/audio capture, VAD/ASR translation-to-speech pipeline, timing, recovery, telemetry, and Qt desktop UI.

## Validation limits
Two GUI-dependent tests were skipped because PySide6 is unavailable locally. Windows build/installer/GUI smoke checks, real Whisper/Piper/Gemini provider execution, live IPTV, and synchronized A/V dubbing remain unvalidated. Legal streams only; no DRM/authentication/geoblock circumvention.

## Repository transfer status
This repository contains release metadata/bootstrap documentation, not the full source tree. The full source snapshot is in the verified ZIP.
