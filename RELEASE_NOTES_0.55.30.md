# Live Dubbing v0.55.30

## Change
Fixes an integration gap in the capture clock telemetry: the desktop UI refresh now forwards the active controller's clock drift (ppm), observation count, and timeline discontinuity/re-anchor count to the telemetry formatter. The formatter now displays the observation count ("Clock samples N"). Malformed diagnostic values remain ignored safely.

## Validation (local snapshot)
- Focused tests: 69 passed, 24 subtests passed.
- Full suite: 344 passed, 2 skipped, 79 subtests passed.
- compileall: passed.
- ZIP: 81 files, 180,089 bytes; testzip returned None; no Python/test caches included.
- SHA-256: 5b45c0460376f6ad01dc14519aecbc22f4a38542452486b208d06d59a476350c

Qt-dependent skips are due to PySide6 unavailable in this environment. No Windows build, real IPTV, live audio device, ASR/TTS/API, or A/V sync test is claimed.

**Source mirror caveat:** the repository still does not contain the full application source tree. This commit documents the release; it does not pretend the application source was pushed.
