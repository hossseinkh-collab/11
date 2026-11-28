# Live Dubbing

Windows desktop application for internet TV playback and intelligent Persian live dubbing.

## Latest source release snapshot
- Version: **v0.52.53**
- Archive: `live_dubbing_app_v0_52_53.zip` (86 files; ZIP integrity verified; no cache files)
- SHA-256: `817ca1628d41758de352cc6608d075d844209b6c4bb307136985dbb1f4293c30`
- Tests: **261 passed, 2 skipped, 64 subtests passed**
- `compileall`: passed

## Current change
Added a dependency-free WAV-to-mixer PCM16 adapter for Piper output: validates uncompressed PCM16 mono/stereo WAV, maps channels (mono duplication or stereo average), and converts sample rates via basic linear interpolation. It returns raw PCM bytes. This is not yet wired into live playback; interpolation is not a high-quality anti-aliasing resampler.

Previous change: a backend-neutral stateful PCM block mixer for aligned 16-bit mono/stereo PCM with speech-driven ducking, attack/release envelope continuity across blocks, linked stereo limiting, reset and validation. It is not connected to the live player yet.

Prior improvements: capture-age freshness policy, smart late-speech cutoff, frozen video-clock calibration snapshots, capture chunk-start mapping, immutable ASR timing snapshots, reconnect callback generation isolation, audio silence/starvation diagnostics, capture termination classification, bounded reconnect retry and safe FFmpeg/FFplay lifecycle.

## Scope
IPTV catalog/import, stream health, FFmpeg playback/audio capture, VAD/ASR translation-to-speech pipeline, timing, recovery, telemetry, and Qt desktop UI.

## Validation limits
Two GUI-dependent tests were skipped because PySide6 is unavailable locally. Windows build/installer/GUI smoke checks, real Whisper/Piper/Gemini provider execution, live IPTV, and synchronized A/V dubbing remain unvalidated. Legal streams only; no DRM/authentication/geoblock circumvention.

## Repository transfer status
This repository contains release metadata/bootstrap documentation, not the full source tree. The full source snapshot is provided in the verified ZIP.
