# Live Dubbing

Windows desktop prototype for lawful internet-TV playback and Persian live dubbing.

## Latest locally verified package — v0.55.39 (2026-12-04)

- Clean ZIP: 81 files; ZIP integrity passed; no `__pycache__`, `.pytest_cache`, or `.pyc`.
- SHA-256: `f6b9e30108e2785b0c551193bf3b06e6bee4cd0f7bb55c9ad84ee0f718ee31df`
- Full test suite on a fresh extraction: **359 passed, 2 skipped, 91 subtests passed**.
- `python -m compileall -q main.py src scripts`: passed.
- The ZIP is archived in the project Library; it is not published as a public GitHub binary asset.

## Source mirror status

**The complete application source and test suite are not yet committed in this GitHub repository.** This repository currently contains release/development notes, patch artifacts and CI metadata, not the full `src/` and `tests/` trees.

## Windows QA workflow

`.github/workflows/windows-ci.yml` requires both `src/` and `tests/` before proceeding. Since 2026-12-04, it fails explicitly when either directory is missing instead of skipping all QA steps and producing a misleading green result. After the complete source is mirrored, it installs Python, PySide6 and FFmpeg, runs the GUI smoke test, full pytest suite, compileall and Windows build smoke.

## Validation limits

No actual Windows executable/installer build, real PySide6 window run, physical audio-device playback, live IPTV playback, real Whisper/Piper/Gemini provider call, or renderer-level A/V synchronization has been verified for v0.55.39. Two Qt-dependent tests were skipped because PySide6 is unavailable in the local validation environment.

Only lawful streams; no DRM, authentication, or geoblock bypass.
