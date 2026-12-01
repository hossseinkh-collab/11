# Live Dubbing v0.55.29

## Change
- The live UI telemetry line now shows capture timeline clock drift in ppm and the count of capture-clock discontinuity re-anchors.
- Invalid/non-finite diagnostics are ignored safely.
- This is capture-clock diagnostics only; it does not claim decoded-frame presentation sync or end-to-end A/V synchronization.

## Validation
- `pytest`: 343 passed, 2 skipped, 79 subtests passed.
- `compileall`: passed.
- Version and Inno Setup installer version: `0.55.29`.
- Clean archive: 81 files, 179,809 bytes; ZIP integrity passed; no cache/pyc artifacts.
- SHA-256: `e11ffef518601675f38a668e7cca2454f0eb741705e428812467dc513515e541`
- Qt-dependent tests skipped because PySide6 is unavailable in this environment. No Windows build, installer, live stream, real Whisper/Piper/Gemini, or hardware audio test was run.

## Source mirror limitation
The full source tree is not yet mirrored in this GitHub repository. The release archive is attached to this ChatGPT conversation and stored in the user's Library. The connector used here supports UTF-8 repository files but not uploading binary ZIPs or a local authenticated git push.
