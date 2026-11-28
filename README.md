# Live Dubbing

Windows desktop application for internet TV playback and intelligent Persian live dubbing.

## Latest source release snapshot
- Version: **v0.52.55**
- Archive: `live_dubbing_app_v0_52_55.zip` (79 files; ZIP integrity verified; no cache files)
- SHA-256: `2e9dc7f847a958e4a62dd8f42016d1a3a94528a3aab394c84790fccdefc21ede`
- Tests: **263 passed, 2 skipped, 64 subtests passed**
- `compileall`: passed

## Current change
Fixed WAV-to-PCM16 conversion so stereo input retains separate left/right channels when stereo output is requested, including when sample-rate conversion is active. Added two regression tests. This adapter is not yet connected to the live playback path and uses basic linear interpolation.

## Repository status
This GitHub repository is a release metadata mirror, not yet the full application source tree. The verified source ZIP is archived in the user's ChatGPT Library. GitHub Actions workflows in the ZIP are not running in this repository until source files and workflows are committed here.

## Scope
IPTV catalog/import, stream health, FFmpeg playback/audio capture, VAD/ASR translation-to-speech pipeline, timing, recovery, telemetry, and Qt desktop UI.

## Validation limits
2 GUI tests skipped locally because PySide6 is unavailable and network/DNS prevents installing it. Windows GUI/build/installer smoke checks, real Whisper/Piper/Gemini execution, live IPTV, and synchronized A/V dubbing remain unvalidated. Legal streams only; no DRM/authentication/geoblock circumvention.
