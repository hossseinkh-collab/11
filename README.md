# Live Dubbing

Windows desktop prototype for lawful internet-TV playback and Persian live dubbing.

## Latest locally verified package — v0.55.33 (2026-12-02)

- Clean ZIP: 81 files, 181,548 bytes; ZIP integrity passed; no `__pycache__`, `.pytest_cache`, or `.pyc`.
- SHA-256: `186d5ad5ac49354980c8bb6cd55687bb98d93231547d10601ecd77961acc585c`
- Full test suite on a fresh extraction: **348 passed, 2 skipped, 91 subtests passed**.
- `python -m compileall -q main.py src scripts`: passed on the development tree and fresh extraction.
- Patch: [patches/v0.55.33.patch](patches/v0.55.33.patch); [release notes](RELEASE_NOTES_0.55.33.md).
- The ZIP is archived in the project Library/development conversation; it is not published as a public GitHub binary asset.

## Source mirror status

**The complete application source and test suite are not yet committed in this GitHub repository.** This repository currently contains release/development notes, patch artifacts and CI metadata, not the full `src/` and `tests/` trees. The v0.55.33 patch contains the source and regression-test diff, but it has not been integrated into a complete GitHub source mirror.

## Windows QA workflow

`.github/workflows/windows-ci.yml` installs Python, PySide6 and FFmpeg, runs the GUI smoke test, full pytest suite, compileall and build smoke only when both `src/` and `tests/` exist. The latest recorded run (2026-12-01, run #21) completed successfully **because the source-presence guard skipped all QA/build steps**. It is not evidence of a Windows build or GUI test.

## Validation limits

No actual Windows executable/installer build, real PySide6 window run, physical audio-device playback, live IPTV playback, real Whisper/Piper/Gemini provider call, or renderer-level A/V synchronization has been verified for v0.55.33. Two Qt-dependent tests were skipped because PySide6 is unavailable in the local validation environment.

Only lawful streams; no DRM, authentication, or geoblock bypass.
