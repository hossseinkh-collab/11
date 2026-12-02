# Live Dubbing v0.55.33

## Change
`CapturePCMAdapter` now accepts only actual integer source channel counts 1 (mono) and 2 (stereo). It rejects booleans, floats, strings and invalid counts instead of relying on Python equality/coercion behavior. A regression test covers the rejected values.

## Validation
- Full suite on clean extracted ZIP: **348 passed, 2 skipped, 91 subtests passed**.
- `compileall`: passed on development and clean extracted package.
- ZIP: 81 files, 181,548 bytes; `testzip()` passed; no cache or bytecode files.
- ZIP SHA-256: `186d5ad5ac49354980c8bb6cd55687bb98d93231547d10601ecd77961acc585c`.
- Patch SHA-256: `05645f504c7532593ed1704e441ed97b7d6a51c8934ea0e593442413796693e0`.
- Two Qt-dependent tests skipped because PySide6 is unavailable locally.
- No Windows build/installer, real GUI/device, live IPTV, real Whisper/Piper/Gemini or A/V-sync validation is claimed.
