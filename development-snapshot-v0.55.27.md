# Development patch v0.55.27

## Source baseline and scope
This reproducible patch is based on the complete Library archive `live_dubbing_app_v0_55_26.zip`. GitHub's README currently advertises v0.55.38, but its complete source archive is not present in this Library or repository. This patch therefore does **not** claim to supersede v0.55.38; apply it only to the v0.55.26 source baseline.

## Changes
- Experimental Qt PCM output now exposes normalized QAudioSink state, output device description, and backend errors.
- Start-time QAudioSink errors close the QIODevice, stop the sink, and propagate a safe diagnostic.
- Output-stop errors are handled best-effort: the QIODevice still closes, FIFO/session cleanup completes, and controller detachment continues while the error is retained.
- PCM coordinator retains start/stop failures and exposes Qt state/device/error in stats.
- Single-line UI telemetry displays state, device, and bounded/whitespace-normalized error detail.
- Added mocked Qt tests for clean start/stop, unsupported PCM format, and failed sink start rollback.

## Validation
- `pytest -q`: **340 passed, 2 skipped, 79 subtests passed**.
- `python -m compileall -q main.py src scripts`: passed.
- FFmpeg 7.1.5 available; synthetic/local FFmpeg tests ran in suite.
- PySide6 not installed (ModuleNotFoundError); 2 real GUI tests skipped. Qt adapter behavior covered with fake Qt classes.
- ZIP: 81 files, no directory entries, no pycache/pyc, `testzip()` passed.
- Secret-pattern scan: passed.
- Windows build/installer, physical audio device, live IPTV, real Piper/Whisper/Gemini, and A/V synchronization are not verified.

## Package
- `live_dubbing_app_v0_55_27.zip`
- SHA-256: `1426f9239e91331b7aab16c444b72b78646536a186f121627c0b29d97f3a0422`

## Patch
- `source-patch-v0.55.27.patch`
- SHA-256: `1add6fd0a56720aa3b99cb2c512090d2b1c5dd07b553ebf08036ee313ce4baa1`
- Dry-run and application verified against the v0.55.26 archive; the patched tree matched the working tree.